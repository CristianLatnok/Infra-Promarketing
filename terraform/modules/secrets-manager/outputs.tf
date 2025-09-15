# =============================================================================
# OUTPUTS - AWS SECRETS MANAGER
# =============================================================================

output "db_password_secret_arn" {
  description = "ARN del secret de contraseña de base de datos"
  value       = aws_secretsmanager_secret.db_password.arn
}

output "db_password_secret_name" {
  description = "Nombre del secret de contraseña de base de datos"
  value       = aws_secretsmanager_secret.db_password.name
}

output "redis_auth_token_secret_arn" {
  description = "ARN del secret de token de Redis"
  value       = aws_secretsmanager_secret.redis_auth_token.arn
}

output "redis_auth_token_secret_name" {
  description = "Nombre del secret de token de Redis"
  value       = aws_secretsmanager_secret.redis_auth_token.name
}

output "app_credentials_secret_arn" {
  description = "ARN del secret de credenciales de aplicación"
  value       = aws_secretsmanager_secret.app_credentials.arn
}

output "app_credentials_secret_name" {
  description = "Nombre del secret de credenciales de aplicación"
  value       = aws_secretsmanager_secret.app_credentials.name
}
