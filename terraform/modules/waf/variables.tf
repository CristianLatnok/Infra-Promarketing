# =============================================================================
# VARIABLES - AWS WAF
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

variable "aws_region" {
  description = "Región de AWS"
  type        = string
}

variable "alb_arn" {
  description = "ARN del Application Load Balancer"
  type        = string
}

variable "enable_geoblocking" {
  description = "Habilitar bloqueo geográfico"
  type        = bool
  default     = false
}

variable "allowed_countries" {
  description = "Países permitidos para geoblocking"
  type        = list(string)
  default     = ["US", "CA", "MX", "BR", "AR", "CL", "CO", "PE", "UY", "PY", "BO", "EC", "VE", "GY", "SR", "GF", "FK"]
}
