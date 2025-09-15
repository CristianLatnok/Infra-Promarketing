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

variable "instance_type" {
  description = "Tipo de instancia EC2"
  type        = string
}

variable "key_name" {
  description = "Nombre de la clave SSH"
  type        = string
}

variable "private_subnet_ids" {
  description = "IDs de las subredes privadas"
  type        = list(string)
}

variable "security_group_id" {
  description = "ID del Security Group"
  type        = string
}

variable "frontend_target_group_arn" {
  description = "ARN del Target Group para Frontend"
  type        = string
}

variable "backoffice_target_group_arn" {
  description = "ARN del Target Group para Backoffice"
  type        = string
}

variable "webapi_target_group_arn" {
  description = "ARN del Target Group para WebAPI"
  type        = string
}

variable "gameapi_target_group_arn" {
  description = "ARN del Target Group para GameAPI"
  type        = string
}

# Variables para configuración de Auto Scaling Groups
variable "frontend_min_size" {
  description = "Tamaño mínimo del ASG de Frontend"
  type        = number
  default     = 1
}

variable "frontend_max_size" {
  description = "Tamaño máximo del ASG de Frontend"
  type        = number
  default     = 4
}

variable "frontend_desired_capacity" {
  description = "Capacidad deseada del ASG de Frontend"
  type        = number
  default     = 1
}

variable "backoffice_min_size" {
  description = "Tamaño mínimo del ASG de Backoffice"
  type        = number
  default     = 1
}

variable "backoffice_max_size" {
  description = "Tamaño máximo del ASG de Backoffice"
  type        = number
  default     = 2
}

variable "backoffice_desired_capacity" {
  description = "Capacidad deseada del ASG de Backoffice"
  type        = number
  default     = 1
}

variable "webapi_min_size" {
  description = "Tamaño mínimo del ASG de WebAPI"
  type        = number
  default     = 1
}

variable "webapi_max_size" {
  description = "Tamaño máximo del ASG de WebAPI"
  type        = number
  default     = 4
}

variable "webapi_desired_capacity" {
  description = "Capacidad deseada del ASG de WebAPI"
  type        = number
  default     = 1
}

variable "gameapi_min_size" {
  description = "Tamaño mínimo del ASG de GameAPI"
  type        = number
  default     = 1
}

variable "gameapi_max_size" {
  description = "Tamaño máximo del ASG de GameAPI"
  type        = number
  default     = 4
}

variable "gameapi_desired_capacity" {
  description = "Capacidad deseada del ASG de GameAPI"
  type        = number
  default     = 1
}
