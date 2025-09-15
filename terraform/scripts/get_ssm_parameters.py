#!/usr/bin/env python3
"""
Script para obtener parámetros de AWS SSM Parameter Store
Este script te ayuda a obtener las credenciales y configuraciones de forma segura
"""

import boto3
import json
import sys
from botocore.exceptions import ClientError, NoCredentialsError

# Configuración del proyecto
PROJECT_NAME = 'promarketing'
OPERATION_NAME = 'casino-online'
NUM = '001'
REGION = 'ca-central-1'

def get_ssm_client():
    """Crear conexión con AWS SSM"""
    try:
        return boto3.client('ssm', region_name=REGION)
    except NoCredentialsError:
        print("❌ Error: No se encontraron credenciales de AWS.")
        print("💡 Solución: Configura las credenciales con 'aws configure'")
        sys.exit(1)

def get_parameter(ssm_client, parameter_name, with_decryption=False):
    """Obtener un parámetro específico de SSM"""
    try:
        response = ssm_client.get_parameter(
            Name=parameter_name,
            WithDecryption=with_decryption
        )
        return response['Parameter']['Value']
    except ClientError as e:
        error_code = e.response['Error']['Code']
        if error_code == 'ParameterNotFound':
            print(f"❌ Error: No se encontró el parámetro '{parameter_name}'")
        elif error_code == 'AccessDenied':
            print(f"❌ Error: No tienes permisos para ver el parámetro '{parameter_name}'")
        else:
            print(f"❌ Error al obtener parámetro '{parameter_name}': {e}")
        return None

def get_all_parameters():
    """Obtener todos los parámetros de configuración"""
    ssm_client = get_ssm_client()
    
    print("🔍 Obteniendo parámetros de configuración...\n")
    
    # Lista de parámetros que necesitamos
    parameters = {
        'Contraseña de base de datos': f'/{PROJECT_NAME}/{OPERATION_NAME}/{NUM}/database/password',
        'Token de autenticación de Redis': f'/{PROJECT_NAME}/{OPERATION_NAME}/{NUM}/redis/auth-token',
        'Dirección de base de datos': f'/{PROJECT_NAME}/{OPERATION_NAME}/{NUM}/database/endpoint',
        'Puerto de base de datos': f'/{PROJECT_NAME}/{OPERATION_NAME}/{NUM}/database/port',
        'Dirección de Redis': f'/{PROJECT_NAME}/{OPERATION_NAME}/{NUM}/redis/endpoint',
        'Puerto de Redis': f'/{PROJECT_NAME}/{OPERATION_NAME}/{NUM}/redis/port'
    }
    
    # Parámetros que requieren decriptación
    encrypted_params = [
        f'/{PROJECT_NAME}/{OPERATION_NAME}/{NUM}/database/password',
        f'/{PROJECT_NAME}/{OPERATION_NAME}/{NUM}/redis/auth-token'
    ]
    
    results = {}
    
    for description, param_name in parameters.items():
        print(f"📋 {description}:")
        with_decryption = param_name in encrypted_params
        value = get_parameter(ssm_client, param_name, with_decryption)
        
        if value is not None:
            print(f"   ✅ {value}")
            results[param_name] = value
        else:
            results[param_name] = None
        print()
    
    return results

def get_specific_parameter(parameter_name, with_decryption=False):
    """Obtener un parámetro específico"""
    ssm_client = get_ssm_client()
    
    # Si no se especifica el nombre completo, construir la ruta
    if not parameter_name.startswith('/'):
        parameter_name = f'/{PROJECT_NAME}/{OPERATION_NAME}/{NUM}/{parameter_name}'
    
    value = get_parameter(ssm_client, parameter_name, with_decryption)
    if value is not None:
        print(f"✅ Valor del parámetro '{parameter_name}': {value}")
    return value

def list_all_parameters():
    """Mostrar todos los parámetros del proyecto"""
    ssm_client = get_ssm_client()
    
    try:
        response = ssm_client.describe_parameters(
            ParameterFilters=[
                {
                    'Key': 'Name',
                    'Option': 'BeginsWith',
                    'Values': [f'/{PROJECT_NAME}/{OPERATION_NAME}/{NUM}/']
                }
            ]
        )
        
        print(f"📋 Parámetros encontrados para {PROJECT_NAME}-{OPERATION_NAME}-{NUM}:")
        print("-" * 60)
        
        for param in response['Parameters']:
            print(f"📌 Nombre: {param['Name']}")
            print(f"   Tipo: {param['Type']}")
            print(f"   Descripción: {param.get('Description', 'Sin descripción')}")
            print(f"   Última modificación: {param['LastModifiedDate']}")
            print()
            
    except ClientError as e:
        print(f"❌ Error al listar parámetros: {e}")

def main():
    """Función principal del script"""
    if len(sys.argv) > 1:
        command = sys.argv[1].lower()
        
        if command == 'list':
            list_all_parameters()
        elif command == 'get' and len(sys.argv) > 2:
            param_name = sys.argv[2]
            with_decryption = '--decrypt' in sys.argv
            get_specific_parameter(param_name, with_decryption)
        elif command == 'help':
            print_help()
        else:
            print("❌ Comando no reconocido.")
            print("💡 Usa 'python get_ssm_parameters.py help' para ver la ayuda")
    else:
        # Por defecto, obtener todos los parámetros
        results = get_all_parameters()
        
        # Verificar si todos los parámetros se obtuvieron correctamente
        failed_params = [k for k, v in results.items() if v is None]
        if failed_params:
            print(f"⚠️  Advertencia: {len(failed_params)} parámetros no se pudieron obtener.")
        else:
            print("✅ ¡Todos los parámetros obtenidos correctamente!")

def print_help():
    """Mostrar ayuda del script"""
    print("""
🚀 Script para obtener parámetros de AWS SSM Parameter Store

Uso: python get_ssm_parameters.py [comando] [opciones]

Comandos:
  (sin comando)     Obtener todos los parámetros del proyecto
  list             Mostrar todos los parámetros disponibles
  get <nombre>     Obtener un parámetro específico
  help             Mostrar esta ayuda

Opciones:
  --decrypt        Desencriptar parámetros seguros (solo con 'get')

Ejemplos:
  python get_ssm_parameters.py
  python get_ssm_parameters.py list
  python get_ssm_parameters.py get database/password --decrypt
  python get_ssm_parameters.py get redis/endpoint
""")

if __name__ == "__main__":
    main()
