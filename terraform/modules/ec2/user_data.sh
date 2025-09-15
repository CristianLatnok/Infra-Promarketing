#!/bin/bash

# Actualizar el sistema
yum update -y

# Instalar Docker
yum install -y docker
systemctl start docker
systemctl enable docker
usermod -a -G docker ec2-user

# Instalar Docker Compose
curl -L "https://github.com/docker/compose/releases/latest/download/docker-compose-$(uname -s)-$(uname -m)" -o /usr/local/bin/docker-compose
chmod +x /usr/local/bin/docker-compose

# Instalar Node.js
curl -fsSL https://rpm.nodesource.com/setup_18.x | bash -
yum install -y nodejs

# Instalar Nginx
yum install -y nginx
systemctl start nginx
systemctl enable nginx

# Crear directorio para la aplicación
mkdir -p /opt/${project_name}-${operation_name}
cd /opt/${project_name}-${operation_name}

# Crear archivo de configuración básico para Nginx
cat > /etc/nginx/conf.d/${project_name}-${operation_name}.conf << 'EOF'
server {
    listen 80;
    server_name _;
    
    location / {
        proxy_pass http://localhost:3000;
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto $scheme;
    }
    
    location /api/ {
        proxy_pass http://localhost:8080/;
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto $scheme;
    }
    
    location /game/ {
        proxy_pass http://localhost:9090/;
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto $scheme;
    }
}
EOF

# Reiniciar Nginx
systemctl restart nginx

# Crear un script de inicio básico
cat > /opt/${project_name}-${operation_name}/start.sh << 'EOF'
#!/bin/bash
echo "Iniciando servicios de ${project_name}-${operation_name}..."
# Aquí se pueden agregar comandos específicos para iniciar cada servicio
EOF

chmod +x /opt/${project_name}-${operation_name}/start.sh

# Log de finalización
echo "Configuración completada para ${project_name}-${operation_name}" >> /var/log/user-data.log
