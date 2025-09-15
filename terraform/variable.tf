# ========================================== #
# VARIABLES DE CONFIGURACIÓN - CASINO ONLINE #
# ========================================== #

# -----------------------------------------------------------------------------
# CONFIGURACIÓN DEL PROYECTO
# -----------------------------------------------------------------------------

variable "aws_region" {
  description = "Región de AWS donde se desplegará la infraestructura"
  type        = string
  default     = "ca-central-1"
}

variable "project_name" {
  description = "Nombre del proyecto"
  type        = string
  default     = "promarketing"
}

variable "operation_name" {
  description = "Nombre de la operación"
  type        = string
  default     = "casino-online"
}

variable "environment" {
  description = "Ambiente de despliegue"
  type        = string
  default     = "poc"
}

variable "num" {
  description = "Identificador único o número"
  type        = string
  default     = "001"
}

# -----------------------------------------------------------------------------
# CONFIGURACIÓN DE RED
# -----------------------------------------------------------------------------

variable "vpc_main_cidr" {
  description = "CIDR block para la VPC principal"
  type        = string
  default     = "10.0.0.0/16"
}

variable "vpc_data_cidr" {
  description = "CIDR block para la VPC de datos"
  type        = string
  default     = "10.1.0.0/16"
}

variable "availability_zones" {
  description = "Zonas de disponibilidad a utilizar"
  type        = list(string)
  default     = ["ca-central-1a", "ca-central-1b"]
}

# -----------------------------------------------------------------------------
# CONFIGURACIÓN DE INSTANCIAS EC2
# -----------------------------------------------------------------------------

variable "instance_type" {
  description = "Tipo de instancia EC2"
  type        = string
  default     = "t3.small"
}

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

variable "key_name" {
  description = "Nombre de la clave SSH para acceso a las instancias"
  type        = string
  default     = "promarketing-key"
}

# -----------------------------------------------------------------------------
# CONFIGURACIÓN DE BASE DE DATOS
# -----------------------------------------------------------------------------

variable "db_instance_class" {
  description = "Clase de instancia RDS"
  type        = string
  default     = "db.t3.micro"
}

variable "db_allocated_storage" {
  description = "Almacenamiento asignado para RDS"
  type        = number
  default     = 20
}

variable "db_engine_version" {
  description = "Versión del motor de base de datos"
  type        = string
  default     = "13.7"
}

variable "db_password" {
  description = "Contraseña de la base de datos"
  type        = string
  sensitive   = true
  default     = ""
}

variable "db_password_ssm_parameter_name" {
  description = "Nombre del parámetro SSM para la contraseña de la base de datos"
  type        = string
  default     = ""
}

# -----------------------------------------------------------------------------
# CONFIGURACIÓN DE REDIS
# -----------------------------------------------------------------------------

variable "redis_node_type" {
  description = "Tipo de nodo para Redis"
  type        = string
  default     = "cache.t3.micro"
}

variable "redis_num_cache_clusters" {
  description = "Número de nodos en el cluster de Redis"
  type        = number
  default     = 1
}

variable "redis_automatic_failover_enabled" {
  description = "Habilitar failover automático en Redis"
  type        = bool
  default     = false
}

variable "redis_multi_az_enabled" {
  description = "Habilitar Multi-AZ en Redis"
  type        = bool
  default     = false
}

variable "redis_auth_token" {
  description = "Token de autenticación para Redis"
  type        = string
  sensitive   = true
  default     = ""
}

variable "redis_auth_token_ssm_parameter_name" {
  description = "Nombre del parámetro SSM para el token de autenticación de Redis"
  type        = string
  default     = ""
}

# -----------------------------------------------------------------------------
# CONFIGURACIÓN DE SEGURIDAD
# -----------------------------------------------------------------------------

variable "allowed_ssh_cidrs" {
  description = "CIDRs permitidos para acceso SSH"
  type        = list(string)
  default     = ["0.0.0.0/0"]
}

variable "bastion_instance_type" {
  description = "Tipo de instancia para el bastion host"
  type        = string
  default     = "t3.nano"
}

variable "enable_geoblocking" {
  description = "Habilitar bloqueo geográfico en WAF"
  type        = bool
  default     = false
}

variable "allowed_countries" {
  description = "Países permitidos para geoblocking"
  type        = list(string)
  default     = ["US", "CA", "MX", "BR", "AR", "CL", "CO", "PE", "UY", "PY", "BO", "EC", "VE", "GY", "SR", "GF", "FK"]
}

# -----------------------------------------------------------------------------
# CONFIGURACIÓN DE APLICACIÓN
# -----------------------------------------------------------------------------

variable "app_api_key" {
  description = "API Key para la aplicación"
  type        = string
  sensitive   = true
  default     = ""
}

variable "app_jwt_secret" {
  description = "JWT Secret para la aplicación"
  type        = string
  sensitive   = true
  default     = ""
}

variable "app_encryption_key" {
  description = "Clave de encriptación para la aplicación"
  type        = string
  sensitive   = true
  default     = ""
}

# -----------------------------------------------------------------------------
# CONFIGURACIÓN DE MONITOREO
# -----------------------------------------------------------------------------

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

# -----------------------------------------------------------------------------
# CONFIGURACIÓN DE CERTIFICADO SSL
# -----------------------------------------------------------------------------

variable "domain_name" {
  description = "Nombre de dominio para el certificado SSL"
  type        = string
  default     = "promarketing-casino-online.com"
}

# -----------------------------------------------------------------------------
# CONFIGURACIÓN DE S3
# -----------------------------------------------------------------------------

variable "s3_bucket_name" {
  description = "Nombre del bucket S3"
  type        = string
  default     = "promarketing-casino-online-001-static-content"
}