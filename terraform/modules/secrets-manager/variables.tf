# =============================================================================
# VARIABLES - AWS SECRETS MANAGER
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

variable "environment" {
  description = "Ambiente de despliegue"
  type        = string
}

variable "db_password" {
  description = "Contraseña de la base de datos"
  type        = string
  sensitive   = true
}

variable "redis_auth_token" {
  description = "Token de autenticación para Redis"
  type        = string
  sensitive   = true
}

variable "app_api_key" {
  description = "API Key para la aplicación"
  type        = string
  sensitive   = true
  default     = ""
}

variable "app_jwt_secret" {
  description = "JWT Secret para la aplicación"
  type        = string
  sensitive   = true
  default     = ""
}

variable "app_encryption_key" {
  description = "Clave de encriptación para la aplicación"
  type        = string
  sensitive   = true
  default     = ""
}
