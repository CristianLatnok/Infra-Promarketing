# SSM PARAMETERS PARA CREDENCIALES 
# =============================================================================

# SSM Parameter para contraseña de base de datos
resource "aws_ssm_parameter" "db_password" {
  name  = "/${var.project_name}/${var.operation_name}/${var.num}/database/password"
  type  = "SecureString"
  value = var.db_password

  description = "Contraseña de la base de datos para ${var.project_name}-${var.operation_name}"

  tags = {
    Name = "ssm-${var.project_name}-${var.operation_name}-${var.num}-db-password"
  }
}

# SSM Parameter para token de autenticación de Redis
resource "aws_ssm_parameter" "redis_auth_token" {
  name  = "/${var.project_name}/${var.operation_name}/${var.num}/redis/auth-token"
  type  = "SecureString"
  value = var.redis_auth_token

  description = "Token de autenticación de Redis para ${var.project_name}-${var.operation_name}"

  tags = {
    Name = "ssm-${var.project_name}-${var.operation_name}-${var.num}-redis-token"
  }
}
