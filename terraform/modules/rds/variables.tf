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

variable "data_subnet_ids" {
  description = "IDs de las subredes de datos"
  type        = list(string)
}

variable "security_group_id" {
  description = "ID del Security Group de RDS"
  type        = string
}

variable "db_instance_class" {
  description = "Clase de instancia RDS"
  type        = string
}

variable "db_allocated_storage" {
  description = "Almacenamiento asignado para RDS"
  type        = number
}

variable "db_engine_version" {
  description = "Versión del motor de base de datos"
  type        = string
}

variable "db_name" {
  description = "Nombre de la base de datos"
  type        = string
  default     = "promarketing_casino"
}

variable "db_username" {
  description = "Usuario de la base de datos"
  type        = string
  default     = "admin"
}

variable "db_password" {
  description = "Contraseña de la base de datos"
  type        = string
  sensitive   = true
}

variable "skip_final_snapshot" {
  description = "Saltar snapshot final al eliminar"
  type        = bool
  default     = true
}

variable "deletion_protection" {
  description = "Protección contra eliminación"
  type        = bool
  default     = false
}
