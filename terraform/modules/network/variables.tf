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

variable "vpc_main_cidr" {
  description = "CIDR block para la VPC principal"
  type        = string
}

variable "vpc_data_cidr" {
  description = "CIDR block para la VPC de datos"
  type        = string
}

variable "availability_zones" {
  description = "Zonas de disponibilidad a utilizar"
  type        = list(string)
}
