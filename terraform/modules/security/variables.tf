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
  description = "ID de la VPC principal"
  type        = string
}

variable "data_vpc_id" {
  description = "ID de la VPC de datos"
  type        = string
}

variable "vpc_cidr" {
  description = "CIDR block de la VPC principal"
  type        = string
}

variable "bastion_security_group_id" {
  description = "ID del security group del bastion host"
  type        = string
  default     = ""
}