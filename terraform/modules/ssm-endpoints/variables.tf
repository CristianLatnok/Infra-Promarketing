# =============================================================================
# VARIABLES - SSM ENDPOINTS MODULE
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

variable "db_endpoint" {
  description = "Endpoint de la base de datos"
  type        = string
}

variable "db_port" {
  description = "Puerto de la base de datos"
  type        = string
}

variable "redis_endpoint" {
  description = "Endpoint de Redis"
  type        = string
}

variable "redis_port" {
  description = "Puerto de Redis"
  type        = string
}
