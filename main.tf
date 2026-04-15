provider "aws" {
  region = var.aws_region
}

# --- VPC & Networking Setup ---
resource "aws_vpc" "main" {
  cidr_block = "10.0.0.0/16"
  enable_dns_support   = true
  enable_dns_hostnames = true
  tags = {
    Name = "cloud-task-vpc"
  }
}

resource "aws_subnet" "public" {
  count             = 2
  vpc_id            = aws_vpc.main.id
  cidr_block        = cidrsubnet(aws_vpc.main.cidr_block, 8, count.index)
  availability_zone = element(["us-east-1a", "us-east-1b"], count.index)
  map_public_ip_on_launch = true
}

resource "aws_subnet" "private" {
  count             = 2
  vpc_id            = aws_vpc.main.id
  cidr_block        = cidrsubnet(aws_vpc.main.cidr_block, 8, count.index + 2)
  availability_zone = element(["us-east-1a", "us-east-1b"], count.index)
}

# --- RDS PostgreSQL Database ---
resource "aws_db_subnet_group" "rds_subnet" {
  name       = "rds-subnet-group"
  subnet_ids = aws_subnet.private[*].id
}

resource "aws_db_instance" "taskdb" {
  allocated_storage    = 20
  storage_type         = "gp2"
  engine               = "postgres"
  engine_version       = "15.3"
  instance_class       = "db.t3.micro"
  identifier           = "taskdb"
  username             = var.db_user
  password             = var.db_password
  db_subnet_group_name = aws_db_subnet_group.rds_subnet.name
  skip_final_snapshot  = true
  publicly_accessible  = false
}

# --- ECS Cluster for Backend & Frontend ---
resource "aws_ecs_cluster" "cluster" {
  name = "cloud-task-cluster"
}

# (Note: In a true deployment, we would build the ECR repo, 
# push the Docker image, and define aws_ecs_task_definition and 
# aws_ecs_service here).

# --- API Gateway (Networking/Security) ---
resource "aws_apigatewayv2_api" "backend_api" {
  name          = "task-backend-api"
  protocol_type = "HTTP"
  description   = "API Gateway for Node.js Backend"
}

resource "aws_apigatewayv2_integration" "ecs_integration" {
  api_id           = aws_apigatewayv2_api.backend_api.id
  integration_type = "HTTP_PROXY"
  
  # This should point to an ALB or Network Load Balancer in real setup
  integration_uri    = "http://dummy-internal-alb-url.com/{proxy}" 
  integration_method = "ANY"
}

resource "aws_apigatewayv2_route" "default_route" {
  api_id    = aws_apigatewayv2_api.backend_api.id
  route_key = "ANY /{proxy+}"
  target    = "integrations/${aws_apigatewayv2_integration.ecs_integration.id}"
}

resource "aws_apigatewayv2_stage" "prod" {
  api_id      = aws_apigatewayv2_api.backend_api.id
  name        = "$default"
  auto_deploy = true
}
