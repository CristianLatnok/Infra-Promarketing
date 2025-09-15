# =========================================#
# CONFIGURACIÓN DE VALORES - CASINO ONLINE #
# =========================================#

# -----------------------------------------------------------------------------
# CONFIGURACIÓN DEL PROYECTO
# -----------------------------------------------------------------------------
aws_region     = "ca-central-1"
project_name   = "promarketing"
operation_name = "casino-online"
num            = "001"
environment    = "prod"

# -----------------------------------------------------------------------------
# CONFIGURACIÓN DE RED
# -----------------------------------------------------------------------------
vpc_main_cidr       = "10.0.0.0/16"
vpc_data_cidr       = "10.1.0.0/16"
availability_zones  = ["ca-central-1a", "ca-central-1b"]

# -----------------------------------------------------------------------------
# CONFIGURACIÓN DE INSTANCIAS EC2 (OPTIMIZADO PARA COSTOS)
# -----------------------------------------------------------------------------
instance_type = "t3.small"
key_name      = "promarketing-key"

# Configuración de Auto Scaling Groups optimizada
frontend_min_size         = 1
frontend_max_size         = 4
frontend_desired_capacity = 1

backoffice_min_size         = 1
backoffice_max_size         = 2
backoffice_desired_capacity = 1

webapi_min_size         = 1
webapi_max_size         = 4
webapi_desired_capacity = 1

gameapi_min_size         = 1
gameapi_max_size         = 4
gameapi_desired_capacity = 1

# -----------------------------------------------------------------------------
# CONFIGURACIÓN DE BASE DE DATOS
# -----------------------------------------------------------------------------
db_instance_class     = "db.t3.micro"
db_allocated_storage  = 20
db_engine_version     = "15.5"
db_password           = "PromarketingCasino2024!"

# -----------------------------------------------------------------------------
# CONFIGURACIÓN DE REDIS (OPTIMIZADO PARA COSTOS)
# -----------------------------------------------------------------------------
redis_node_type  = "cache.t3.micro"
redis_auth_token = "RedisAuthToken2024!"

# Configuración optimizada de Redis (1 nodo en lugar de 2)
redis_num_cache_clusters        = 1
redis_automatic_failover_enabled = false
redis_multi_az_enabled          = false

# -----------------------------------------------------------------------------
# CONFIGURACIÓN DE CERTIFICADO SSL
# -----------------------------------------------------------------------------
domain_name = "promarketing-casino-online.com"

# -----------------------------------------------------------------------------
# CONFIGURACIÓN DE S3
# -----------------------------------------------------------------------------
s3_bucket_name = "promarketing-casino-online-001-static-content"

# -----------------------------------------------------------------------------
# CONFIGURACIÓN DE SSM PARAMETER STORE
# -----------------------------------------------------------------------------
db_password_ssm_parameter_name      = "/promarketing/casino-online/001/database/password"
redis_auth_token_ssm_parameter_name = "/promarketing/casino-online/001/redis/auth-token"

# -----------------------------------------------------------------------------
# CONFIGURACIÓN DE SEGURIDAD
# -----------------------------------------------------------------------------
allowed_ssh_cidrs     = ["0.0.0.0/0"]  # Cambiar por IPs específicas por control de aceso
bastion_instance_type = "t3.nano"
enable_geoblocking    = false
allowed_countries     = ["US", "CA", "MX", "BR", "AR", "CL", "CO", "PE", "UY", "PY", "BO", "EC", "VE", "GY", "SR", "GF", "FK"]

# -----------------------------------------------------------------------------
# CONFIGURACIÓN DE APLICACIÓN
# -----------------------------------------------------------------------------
app_api_key = "AppAPIKey2024!"
app_jwt_secret = "JWTSecret2024!"
app_encryption_key = "EncryptionKey2024!"

# -----------------------------------------------------------------------------
# CONFIGURACIÓN DE MONITOREO (OPTIMIZADO PARA COSTOS)
# -----------------------------------------------------------------------------
alert_email = "latnok.cristian@gmail.com"  # Correo para Alertamiento

# Configuración optimizada de CloudWatch (15 métricas en lugar de 50)
cloudwatch_metrics_count = 15
enable_detailed_monitoring = false