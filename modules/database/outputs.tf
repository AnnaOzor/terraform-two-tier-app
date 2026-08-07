output "database_endpoint" {
  description = "RDS endpoint"
  value       = aws_db_instance.database.endpoint
}

output "database_id" {
  description = "RDS instance identifier"
  value       = aws_db_instance.database.id
}