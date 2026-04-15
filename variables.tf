variable "aws_region" {
  description = "The AWS region to deploy in"
  default     = "us-east-1"
}

variable "db_user" {
  description = "Database username"
  default     = "admin"
}

variable "db_password" {
  description = "Database password"
  type        = string
  sensitive   = true
}
