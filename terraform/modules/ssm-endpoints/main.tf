
# SSM PARAMETERS PARA ENDPOINTS
# =============================================================================

# SSM Parameter para endpoint de base de datos
resource "aws_ssm_parameter" "db_endpoint" {
  name  = "/${var.project_name}/${var.operation_name}/${var.num}/database/endpoint"
  type  = "String"
  value = var.db_endpoint

  description = "Endpoint de la base de datos para ${var.project_name}-${var.operation_name}"

  tags = {
    Name = "ssm-${var.project_name}-${var.operation_name}-${var.num}-db-endpoint"
  }
}

# SSM Parameter para puerto de base de datos
resource "aws_ssm_parameter" "db_port" {
  name  = "/${var.project_name}/${var.operation_name}/${var.num}/database/port"
  type  = "String"
  value = var.db_port

  description = "Puerto de la base de datos para ${var.project_name}-${var.operation_name}"

  tags = {
    Name = "ssm-${var.project_name}-${var.operation_name}-${var.num}-db-port"
  }
}

# SSM Parameter para endpoint de Redis
resource "aws_ssm_parameter" "redis_endpoint" {
  name  = "/${var.project_name}/${var.operation_name}/${var.num}/redis/endpoint"
  type  = "String"
  value = var.redis_endpoint

  description = "Endpoint de Redis para ${var.project_name}-${var.operation_name}"

  tags = {
    Name = "ssm-${var.project_name}-${var.operation_name}-${var.num}-redis-endpoint"
  }
}

# SSM Parameter para puerto de Redis
resource "aws_ssm_parameter" "redis_port" {
  name  = "/${var.project_name}/${var.operation_name}/${var.num}/redis/port"
  type  = "String"
  value = var.redis_port

  description = "Puerto de Redis para ${var.project_name}-${var.operation_name}"

  tags = {
    Name = "ssm-${var.project_name}-${var.operation_name}-${var.num}-redis-port"
  }
}
