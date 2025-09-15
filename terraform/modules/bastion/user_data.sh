#!/bin/bash

# =============================================================================
# USER DATA SCRIPT - BASTION HOST
# =============================================================================

# Actualizar sistema
yum update -y

# Instalar herramientas útiles
yum install -y htop vim wget curl git

# Instalar AWS CLI v2
curl "https://awscli.amazonaws.com/awscli-exe-linux-x86_64.zip" -o "awscliv2.zip"
unzip awscliv2.zip
./aws/install

# Instalar Session Manager Plugin
yum install -y https://s3.amazonaws.com/ec2-downloads-windows/SSMAgent/latest/linux_amd64/amazon-ssm-agent.rpm

# Configurar CloudWatch Agent
yum install -y amazon-cloudwatch-agent

# Crear directorio para logs
mkdir -p /var/log/bastion

# Configurar logrotate para logs del bastion
cat > /etc/logrotate.d/bastion << EOF
/var/log/bastion/*.log {
    daily
    missingok
    rotate 7
    compress
    notifempty
    create 644 ec2-user ec2-user
}
EOF

# Crear script de conexión SSH
cat > /home/ec2-user/ssh-to-private.sh << 'EOF'
#!/bin/bash

# Script para conectarse a instancias privadas a través del bastion
# Uso: ./ssh-to-private.sh <private-ip> [key-file]

if [ $# -lt 1 ]; then
    echo "Uso: $0 <private-ip> [key-file]"
    echo "Ejemplo: $0 10.0.1.100 ~/.ssh/promarketing-key.pem"
    exit 1
fi

PRIVATE_IP=$1
KEY_FILE=${2:-~/.ssh/promarketing-key.pem}

if [ ! -f "$KEY_FILE" ]; then
    echo "Error: Archivo de clave no encontrado: $KEY_FILE"
    exit 1
fi

echo "Conectándose a $PRIVATE_IP a través del bastion..."
ssh -i "$KEY_FILE" -o StrictHostKeyChecking=no ec2-user@$PRIVATE_IP
EOF

chmod +x /home/ec2-user/ssh-to-private.sh
chown ec2-user:ec2-user /home/ec2-user/ssh-to-private.sh

# Configurar banner de seguridad
cat > /etc/ssh/banner << EOF
***************************************************************************
                    BASTION HOST - ACCESO RESTRINGIDO
***************************************************************************
Este es un servidor bastion para acceso seguro a recursos privados.
Todas las actividades están siendo monitoreadas y registradas.
Acceso autorizado únicamente.
***************************************************************************
EOF

# Configurar SSH para mostrar banner
echo "Banner /etc/ssh/banner" >> /etc/ssh/sshd_config

# Reiniciar SSH daemon
systemctl restart sshd

# Crear archivo de información del bastion
cat > /home/ec2-user/bastion-info.txt << EOF
============================================================================
                    INFORMACIÓN DEL BASTION HOST
============================================================================
Proyecto: ${project_name}
Operación: ${operation_name}
Instancia ID: $(curl -s http://169.254.169.254/latest/meta-data/instance-id)
IP Pública: $(curl -s http://169.254.169.254/latest/meta-data/public-ipv4)
IP Privada: $(curl -s http://169.254.169.254/latest/meta-data/local-ipv4)
Región: $(curl -s http://169.254.169.254/latest/meta-data/placement/region)
Zona: $(curl -s http://169.254.169.254/latest/meta-data/placement/availability-zone)
============================================================================
COMANDOS ÚTILES:
- Ver instancias EC2: aws ec2 describe-instances --query 'Reservations[*].Instances[*].[InstanceId,PrivateIpAddress,Tags[?Key==\`Name\`].Value|[0],State.Name]' --output table
- Conectar a instancia privada: ./ssh-to-private.sh <private-ip>
- Ver logs: tail -f /var/log/bastion/*.log
============================================================================
EOF

chown ec2-user:ec2-user /home/ec2-user/bastion-info.txt

# Log de inicialización
echo "$(date): Bastion host inicializado correctamente" >> /var/log/bastion/init.log
