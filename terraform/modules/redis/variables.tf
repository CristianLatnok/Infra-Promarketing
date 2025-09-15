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

variable "private_subnet_ids" {
  description = "IDs de las subredes privadas"
  type        = list(string)
}

variable "security_group_id" {
  description = "ID del Security Group de Redis"
  type        = string
}

variable "redis_node_type" {
  description = "Tipo de nodo para Redis"
  type        = string
}

variable "num_cache_clusters" {
  description = "Número de nodos en el cluster"
  type        = number
  default     = 2
}

variable "automatic_failover_enabled" {
  description = "Habilitar failover automático"
  type        = bool
  default     = true
}

variable "multi_az_enabled" {
  description = "Habilitar Multi-AZ"
  type        = bool
  default     = true
}

variable "auth_token" {
  description = "Token de autenticación para Redis"
  type        = string
  sensitive   = true
}

variable "snapshot_retention_limit" {
  description = "Días de retención de snapshots"
  type        = number
  default     = 5
}

variable "snapshot_window" {
  description = "Ventana de tiempo para snapshots"
  type        = string
  default     = "03:00-05:00"
}

variable "maintenance_window" {
  description = "Ventana de mantenimiento"
  type        = string
  default     = "sun:05:00-sun:07:00"
}
