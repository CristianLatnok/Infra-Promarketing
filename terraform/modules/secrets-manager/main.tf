# AWS SECRETS MANAGER - GESTIÓN SEGURA DE CREDENCIALES
# =============================================================================

# Secret para contraseña de base de datos
resource "aws_secretsmanager_secret" "db_password" {
  name                    = "/${var.project_name}/${var.operation_name}/${var.num}/database/password"
  description             = "Database password for ${var.project_name}-${var.operation_name}"
  recovery_window_in_days = 7

  tags = {
    Name        = "secret-${var.project_name}-${var.operation_name}-${var.num}-db-password"
    Project     = var.project_name
    Operation   = var.operation_name
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}

# Versión del secret para contraseña de base de datos
resource "aws_secretsmanager_secret_version" "db_password" {
  secret_id     = aws_secretsmanager_secret.db_password.id
  secret_string = var.db_password
}

# Secret para token de autenticación de Redis
resource "aws_secretsmanager_secret" "redis_auth_token" {
  name                    = "/${var.project_name}/${var.operation_name}/${var.num}/redis/auth-token"
  description             = "Redis authentication token for ${var.project_name}-${var.operation_name}"
  recovery_window_in_days = 7

  tags = {
    Name        = "secret-${var.project_name}-${var.operation_name}-${var.num}-redis-token"
    Project     = var.project_name
    Operation   = var.operation_name
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}

# Versión del secret para token de Redis
resource "aws_secretsmanager_secret_version" "redis_auth_token" {
  secret_id     = aws_secretsmanager_secret.redis_auth_token.id
  secret_string = var.redis_auth_token
}

# Secret para credenciales de aplicación (opcional)
resource "aws_secretsmanager_secret" "app_credentials" {
  name                    = "/${var.project_name}/${var.operation_name}/${var.num}/application/credentials"
  description             = "Application credentials for ${var.project_name}-${var.operation_name}"
  recovery_window_in_days = 7

  tags = {
    Name        = "secret-${var.project_name}-${var.operation_name}-${var.num}-app-credentials"
    Project     = var.project_name
    Operation   = var.operation_name
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}

# Versión del secret para credenciales de aplicación
resource "aws_secretsmanager_secret_version" "app_credentials" {
  secret_id = aws_secretsmanager_secret.app_credentials.id
  secret_string = jsonencode({
    api_key    = var.app_api_key
    jwt_secret = var.app_jwt_secret
    encryption_key = var.app_encryption_key
  })
}
