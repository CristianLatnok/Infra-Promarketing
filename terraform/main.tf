# ========================================= #
# INFRAESTRUCTURA PRINCIPAL - CASINO ONLINE # 
# ========================================= #


# Gestion de Red
module "network" {
  source = "./modules/network"

  project_name      = var.project_name
  operation_name    = var.operation_name
  num              = var.num
  vpc_main_cidr    = var.vpc_main_cidr
  vpc_data_cidr    = var.vpc_data_cidr
  availability_zones = var.availability_zones
}

# Grupos de seguridad
module "security" {
  source = "./modules/security"

  project_name   = var.project_name
  operation_name = var.operation_name
  num           = var.num
  vpc_id        = module.network.vpc_main_id
  data_vpc_id   = module.network.vpc_data_id
  vpc_cidr      = module.network.vpc_main_cidr
  bastion_security_group_id = module.bastion.bastion_security_group_id

  depends_on = [module.network, module.bastion]
}

# Gestión segura de credenciales
module "secrets_manager" {
  source = "./modules/secrets-manager"

  project_name      = var.project_name
  operation_name    = var.operation_name
  num              = var.num
  environment      = var.environment
  db_password      = var.db_password
  redis_auth_token = var.redis_auth_token
  app_api_key      = var.app_api_key
  app_jwt_secret   = var.app_jwt_secret
  app_encryption_key = var.app_encryption_key
}

# CloudFront
module "s3_cloudfront" {
  source = "./modules/s3-cloudfront"

  project_name   = var.project_name
  operation_name = var.operation_name
  num           = var.num
  s3_bucket_name = var.s3_bucket_name
}

# ALB
module "alb_acm" {
  source = "./modules/alb-acm"

  project_name      = var.project_name
  operation_name    = var.operation_name
  num              = var.num
  vpc_id           = module.network.vpc_main_id
  public_subnet_ids = module.network.public_subnet_ids
  security_group_id = module.security.alb_security_group_id
  domain_name      = var.domain_name

  depends_on = [module.network, module.security]
}

# Redis
module "redis" {
  source = "./modules/redis"

  project_name       = var.project_name
  operation_name     = var.operation_name
  num               = var.num
  private_subnet_ids = module.network.private_subnet_ids
  security_group_id  = module.security.redis_security_group_id
  redis_node_type    = var.redis_node_type
  auth_token         = var.redis_auth_token

  # Configuración optimizada para costos (1 nodo en lugar de 2)
  num_cache_clusters         = var.redis_num_cache_clusters
  automatic_failover_enabled = var.redis_automatic_failover_enabled
  multi_az_enabled          = var.redis_multi_az_enabled

  depends_on = [module.network, module.security]
}

# RDS Instancia
module "rds" {
  source = "./modules/rds"

  project_name      = var.project_name
  operation_name    = var.operation_name
  num              = var.num
  data_subnet_ids  = module.network.data_subnet_ids
  security_group_id = module.security.rds_security_group_id
  db_instance_class = var.db_instance_class
  db_allocated_storage = var.db_allocated_storage
  db_engine_version = var.db_engine_version
  db_password      = var.db_password

  depends_on = [module.network, module.security]
}

# Parámetros SSM para credenciales (independientes)
module "ssm_credentials" {
  source = "./modules/ssm-credentials"

  project_name      = var.project_name
  operation_name    = var.operation_name
  num              = var.num
  db_password      = var.db_password
  redis_auth_token = var.redis_auth_token
}

# Parámetros SSM para endpoints (dependen de RDS y Redis)
module "ssm_endpoints" {
  source = "./modules/ssm-endpoints"

  project_name      = var.project_name
  operation_name    = var.operation_name
  num              = var.num
  db_endpoint      = module.rds.db_instance_endpoint
  db_port          = module.rds.db_instance_port
  redis_endpoint   = module.redis.redis_primary_endpoint
  redis_port       = module.redis.redis_port

  depends_on = [module.rds, module.redis]
}

# Bastion Host para acceso SSH seguro
module "bastion" {
  source = "./modules/bastion"

  project_name        = var.project_name
  operation_name      = var.operation_name
  num                = var.num
  environment        = var.environment
  vpc_id             = module.network.vpc_main_id
  public_subnet_id   = module.network.public_subnet_ids[0]
  key_name           = var.key_name
  instance_type      = var.bastion_instance_type
  allowed_ssh_cidrs  = var.allowed_ssh_cidrs

  depends_on = [module.network, module.security]
}

# WAF para protección de aplicaciones
module "waf" {
  source = "./modules/waf"

  project_name      = var.project_name
  operation_name    = var.operation_name
  num              = var.num
  environment      = var.environment
  aws_region       = var.aws_region
  alb_arn          = module.alb_acm.alb_arn
  enable_geoblocking = var.enable_geoblocking
  allowed_countries = var.allowed_countries

  depends_on = [module.alb_acm]
}

# EC2
module "ec2" {
  source = "./modules/ec2"

  project_name       = var.project_name
  operation_name     = var.operation_name
  num               = var.num
  instance_type     = var.instance_type
  key_name          = var.key_name
  private_subnet_ids = module.network.private_subnet_ids
  security_group_id  = module.security.ec2_security_group_id
  frontend_target_group_arn = module.alb_acm.frontend_target_group_arn
  backoffice_target_group_arn = module.alb_acm.backoffice_target_group_arn
  webapi_target_group_arn = module.alb_acm.webapi_target_group_arn
  gameapi_target_group_arn = module.alb_acm.gameapi_target_group_arn

  # Configuración optimizada de Auto Scaling Groups
  frontend_min_size         = var.frontend_min_size
  frontend_max_size         = var.frontend_max_size
  frontend_desired_capacity = var.frontend_desired_capacity
  backoffice_min_size       = var.backoffice_min_size
  backoffice_max_size       = var.backoffice_max_size
  backoffice_desired_capacity = var.backoffice_desired_capacity
  webapi_min_size           = var.webapi_min_size
  webapi_max_size           = var.webapi_max_size
  webapi_desired_capacity   = var.webapi_desired_capacity
  gameapi_min_size          = var.gameapi_min_size
  gameapi_max_size          = var.gameapi_max_size
  gameapi_desired_capacity  = var.gameapi_desired_capacity

  depends_on = [module.network, module.security, module.alb_acm]
}

# Monitoreo y alertas
module "monitoring" {
  source = "./modules/monitoring"

  project_name           = var.project_name
  operation_name         = var.operation_name
  num                   = var.num
  environment           = var.environment
  aws_region            = var.aws_region
  asg_name              = module.ec2.frontend_asg_name
  alb_arn_suffix        = module.alb_acm.alb_arn_suffix
  target_group_arn_suffix = module.alb_acm.frontend_target_group_arn_suffix
  rds_instance_id       = module.rds.db_instance_id
  redis_cluster_id      = module.redis.redis_cluster_id
  alert_email           = var.alert_email

  # Configuración optimizada de monitoreo (15 métricas en lugar de 50)
  cloudwatch_metrics_count = var.cloudwatch_metrics_count
  enable_detailed_monitoring = var.enable_detailed_monitoring

  depends_on = [module.ec2, module.alb_acm, module.rds, module.redis]
}