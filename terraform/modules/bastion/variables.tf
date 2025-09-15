# =============================================================================
# VARIABLES - BASTION HOST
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

variable "vpc_id" {
  description = "ID de la VPC"
  type        = string
}

variable "public_subnet_id" {
  description = "ID de la subred pública"
  type        = string
}

variable "key_name" {
  description = "Nombre de la clave SSH"
  type        = string
}

variable "instance_type" {
  description = "Tipo de instancia para el bastion"
  type        = string
  default     = "t3.nano"
}

variable "allowed_ssh_cidrs" {
  description = "CIDRs permitidos para SSH"
  type        = list(string)
  default     = ["0.0.0.0/0"]
}
