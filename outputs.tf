output "api_gateway_url" {
  value       = aws_apigatewayv2_api.backend_api.api_endpoint
  description = "The URL of the API Gateway"
}

output "rds_endpoint" {
  value       = aws_db_instance.taskdb.endpoint
  description = "The connection endpoint for the RDS instance"
}
