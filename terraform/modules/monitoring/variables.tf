# =============================================================================
# VARIABLES - CLOUDWATCH MONITORING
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

variable "asg_name" {
  description = "Nombre del Auto Scaling Group"
  type        = string
}

variable "alb_arn_suffix" {
  description = "Suffix del ARN del ALB"
  type        = string
}

variable "target_group_arn_suffix" {
  description = "Suffix del ARN del Target Group"
  type        = string
}

variable "rds_instance_id" {
  description = "ID de la instancia RDS"
  type        = string
}

variable "redis_cluster_id" {
  description = "ID del cluster Redis"
  type        = string
}

variable "alert_email" {
  description = "Email para notificaciones de alertas"
  type        = string
  default     = ""
}

variable "cloudwatch_metrics_count" {
  description = "Número de métricas de CloudWatch a monitorear"
  type        = number
  default     = 15
}

variable "enable_detailed_monitoring" {
  description = "Habilitar monitoreo detallado (costo adicional)"
  type        = bool
  default     = false
}