#!/bin/bash

# =============================================================================
# SCRIPT PARA CONFIGURAR BACKEND S3 DE TERRAFORM
# =============================================================================

set -e

# Variables
BUCKET_NAME="terraform-state-bucket-promarketing"
DYNAMODB_TABLE="terraform-locks-promarketing"
REGION="ca-central-1"

echo "🚀 Configurando backend S3 para Terraform..."

# Crear bucket S3
echo "📦 Creando bucket S3: $BUCKET_NAME"
aws s3 mb s3://$BUCKET_NAME --region $REGION

# Habilitar versionado
echo "🔄 Habilitando versionado del bucket..."
aws s3api put-bucket-versioning \
    --bucket $BUCKET_NAME \
    --versioning-configuration Status=Enabled

# Habilitar encriptación
echo "🔒 Habilitando encriptación del bucket..."
aws s3api put-bucket-encryption \
    --bucket $BUCKET_NAME \
    --server-side-encryption-configuration '{
        "Rules": [
            {
                "ApplyServerSideEncryptionByDefault": {
                    "SSEAlgorithm": "AES256"
                }
            }
        ]
    }'

# Bloquear acceso público
echo "🛡️ Bloqueando acceso público..."
aws s3api put-public-access-block \
    --bucket $BUCKET_NAME \
    --public-access-block-configuration \
    BlockPublicAcls=true,IgnorePublicAcls=true,BlockPublicPolicy=true,RestrictPublicBuckets=true

# Crear tabla DynamoDB para locks
echo "🔐 Creando tabla DynamoDB para locks: $DYNAMODB_TABLE"
aws dynamodb create-table \
    --table-name $DYNAMODB_TABLE \
    --attribute-definitions AttributeName=LockID,AttributeType=S \
    --key-schema AttributeName=LockID,KeyType=HASH \
    --provisioned-throughput ReadCapacityUnits=5,WriteCapacityUnits=5 \
    --region $REGION

# Esperar a que la tabla esté activa
echo "⏳ Esperando a que la tabla DynamoDB esté activa..."
aws dynamodb wait table-exists --table-name $DYNAMODB_TABLE --region $REGION

echo "✅ Backend S3 configurado correctamente!"
echo ""
echo "📋 Próximos pasos:"
echo "1. Descomenta la configuración en backend.tf"
echo "2. Ejecuta: terraform init -migrate-state"
echo "3. Ejecuta: terraform plan"
echo ""
echo "🔗 Recursos creados:"
echo "   - Bucket S3: s3://$BUCKET_NAME"
echo "   - Tabla DynamoDB: $DYNAMODB_TABLE"
echo "   - Región: $REGION"
