output "db_instance_id" {
  description = "ID de la instancia RDS"
  value       = aws_db_instance.main.id
}

output "db_instance_arn" {
  description = "ARN de la instancia RDS"
  value       = aws_db_instance.main.arn
}

output "db_instance_endpoint" {
  description = "Endpoint de la instancia RDS"
  value       = aws_db_instance.main.endpoint
}

output "db_instance_address" {
  description = "Dirección de la instancia RDS"
  value       = aws_db_instance.main.address
}

output "db_instance_port" {
  description = "Puerto de la instancia RDS"
  value       = aws_db_instance.main.port
}

output "db_subnet_group_id" {
  description = "ID del DB Subnet Group"
  value       = aws_db_subnet_group.main.id
}

output "db_parameter_group_id" {
  description = "ID del DB Parameter Group"
  value       = aws_db_parameter_group.main.id
}
