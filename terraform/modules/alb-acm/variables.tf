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

variable "vpc_id" {
  description = "ID de la VPC"
  type        = string
}

variable "public_subnet_ids" {
  description = "IDs de las subredes públicas"
  type        = list(string)
}

variable "security_group_id" {
  description = "ID del Security Group del ALB"
  type        = string
}

variable "domain_name" {
  description = "Nombre de dominio para el certificado SSL"
  type        = string
}
