# =============================================================================
# OUTPUTS - SSM CREDENTIALS MODULE
# =============================================================================

output "db_password_parameter_name" {
  description = "Nombre del parámetro SSM para contraseña de base de datos"
  value       = aws_ssm_parameter.db_password.name
}

output "redis_auth_token_parameter_name" {
  description = "Nombre del parámetro SSM para token de Redis"
  value       = aws_ssm_parameter.redis_auth_token.name
}
