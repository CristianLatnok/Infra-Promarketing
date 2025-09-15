# =============================================================================
# VARIABLES - SSM CREDENTIALS MODULE
# =============================================================================

variable "project_name" {
  description = "Nombre del proyecto"
  type        = string
}

variable "operation_name" {
  description = "Nombre de la operación"
  type        = string
}

variable "num" {
  description = "Identificador único o número"
  type        = string
}

variable "db_password" {
  description = "Contraseña de la base de datos"
  type        = string
  sensitive   = true
}

variable "redis_auth_token" {
  description = "Token de autenticación de Redis"
  type        = string
  sensitive   = true
}
