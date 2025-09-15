# =============================================================================
# BACKEND S3 - GESTIÓN DE ESTADO DE TERRAFORM
# =============================================================================

terraform {
  backend "s3" {
    bucket         = "terraform-state-bucket-promarketing"
    key            = "casino-online/terraform.tfstate"
    region         = "ca-central-1"
    dynamodb_table = "terraform-locks-promarketing"
    encrypt        = true
    
    versioning {
      enabled = true
    }
  }
}

# Este archivo configura el backend S3 para almacenar el estado de Terraform
# de forma segura y permitir trabajo en equipo.

# Para usar este backend:
# 1. Crear el bucket S3: aws s3 mb s3://terraform-state-bucket-promarketing
# 2. Crear la tabla DynamoDB para locks
# 3. Descomentar la configuración arriba
# 4. Ejecutar: terraform init -migrate-state
