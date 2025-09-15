# =================================== #
# OUTPUTS PRINCIPALES - CASINO ONLINE #
# =================================== #

# -----------------------------------------------------------------------------
# INFORMACIÓN DE CONECTIVIDAD
# -----------------------------------------------------------------------------

output "alb_dns_name" {
  description = "Nombre DNS del Application Load Balancer (URL principal de la aplicación)"
  value       = module.alb_acm.alb_dns_name
}

output "cloudfront_domain_name" {
  description = "Nombre de dominio de CloudFront (para contenido estático)"
  value       = module.s3_cloudfront.cloudfront_domain_name
}

# -----------------------------------------------------------------------------
# INFORMACIÓN DE BASE DE DATOS
# -----------------------------------------------------------------------------

output "rds_endpoint" {
  description = "Endpoint de la base de datos RDS"
  value       = module.rds.db_instance_endpoint
  sensitive   = true
}

output "rds_port" {
  description = "Puerto de la base de datos RDS"
  value       = module.rds.db_instance_port
}

# -----------------------------------------------------------------------------
# INFORMACIÓN DE REDIS
# -----------------------------------------------------------------------------

output "redis_primary_endpoint" {
  description = "Endpoint primario de Redis"
  value       = module.redis.redis_primary_endpoint
  sensitive   = true
}

output "redis_port" {
  description = "Puerto de Redis"
  value       = module.redis.redis_port
}

# -----------------------------------------------------------------------------
# INFORMACIÓN DE ALMACENAMIENTO
# -----------------------------------------------------------------------------

output "s3_bucket_name" {
  description = "Nombre del bucket S3 para contenido estático"
  value       = module.s3_cloudfront.s3_bucket_id
}

# -----------------------------------------------------------------------------
# INFORMACIÓN DE SSM PARAMETERS (PARA SCRIPTS)
# -----------------------------------------------------------------------------

output "db_password_parameter_name" {
  description = "Nombre del parámetro SSM para contraseña de base de datos"
  value       = module.ssm_credentials.db_password_parameter_name
}

output "redis_auth_token_parameter_name" {
  description = "Nombre del parámetro SSM para token de Redis"
  value       = module.ssm_credentials.redis_auth_token_parameter_name
}

# -----------------------------------------------------------------------------
# INFORMACIÓN DE MONITOREO (IDS DE RECURSOS PRINCIPALES)
# -----------------------------------------------------------------------------

output "vpc_main_id" {
  description = "ID de la VPC principal (para troubleshooting)"
  value       = module.network.vpc_main_id
}

output "alb_id" {
  description = "ID del Application Load Balancer (para monitoreo)"
  value       = module.alb_acm.alb_id
}

# -----------------------------------------------------------------------------
# INFORMACIÓN DE SEGURIDAD
# -----------------------------------------------------------------------------

output "bastion_public_ip" {
  description = "IP pública del bastion host"
  value       = module.bastion.bastion_public_ip
}

output "bastion_dns_name" {
  description = "Nombre DNS del bastion host"
  value       = module.bastion.bastion_dns_name
}

# -----------------------------------------------------------------------------
# INFORMACIÓN DE WAF
# -----------------------------------------------------------------------------

output "waf_web_acl_arn" {
  description = "ARN del Web ACL de WAF"
  value       = module.waf.waf_web_acl_arn
}

output "waf_dashboard_url" {
  description = "URL del dashboard de WAF"
  value       = module.waf.waf_dashboard_url
}

# -----------------------------------------------------------------------------
# INFORMACIÓN DE MONITOREO
# -----------------------------------------------------------------------------

output "monitoring_dashboard_url" {
  description = "URL del dashboard de monitoreo"
  value       = module.monitoring.dashboard_url
}

output "sns_topic_arn" {
  description = "ARN del SNS Topic para alertas"
  value       = module.monitoring.sns_topic_arn
}

# -----------------------------------------------------------------------------
# INFORMACIÓN DE SECRETS MANAGER
# -----------------------------------------------------------------------------

output "db_password_secret_arn" {
  description = "ARN del secret de contraseña de base de datos"
  value       = module.secrets_manager.db_password_secret_arn
  sensitive   = true
}

output "redis_auth_token_secret_arn" {
  description = "ARN del secret de token de Redis"
  value       = module.secrets_manager.redis_auth_token_secret_arn
  sensitive   = true
}