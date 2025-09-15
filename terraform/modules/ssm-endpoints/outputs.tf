# =============================================================================
# OUTPUTS - SSM ENDPOINTS MODULE
# =============================================================================

output "db_endpoint_parameter_name" {
  description = "Nombre del parámetro SSM para endpoint de base de datos"
  value       = aws_ssm_parameter.db_endpoint.name
}

output "db_port_parameter_name" {
  description = "Nombre del parámetro SSM para puerto de base de datos"
  value       = aws_ssm_parameter.db_port.name
}

output "redis_endpoint_parameter_name" {
  description = "Nombre del parámetro SSM para endpoint de Redis"
  value       = aws_ssm_parameter.redis_endpoint.name
}

output "redis_port_parameter_name" {
  description = "Nombre del parámetro SSM para puerto de Redis"
  value       = aws_ssm_parameter.redis_port.name
}
