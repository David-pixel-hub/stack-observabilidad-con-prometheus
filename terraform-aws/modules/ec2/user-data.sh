#!/bin/bash
set -e

# Actualizar paquetes del sistema
sudo apt-get update -y

# Agregar memoria Swap de 2GB
sudo fallocate -l 2G /swapfile
sudo chmod 600 /swapfile
sudo mkswap /swapfile
sudo swapon /swapfile
sudo sysctl vm.swappiness=10
sudo sysctl vm.vfs_cache_pressure=50

# Instalar paquetes esenciales
sudo apt-get install -y curl net-tools wget unzip tree jq

# Instalar AWS CLI v2
curl "https://awscli.amazonaws.com/awscli-exe-linux-aarch64.zip" -o "/tmp/awscliv2.zip"
unzip -q /tmp/awscliv2.zip -d /tmp
sudo /tmp/aws/install
rm -rf /tmp/aws /tmp/awscliv2.zip

# Instalar Docker
sudo apt-get install -y docker.io

# Instalar Docker Compose
sudo curl -L "https://github.com/docker/compose/releases/latest/download/docker-compose-$(uname -s)-$(uname -m)" -o /usr/local/bin/docker-compose
sudo chmod +x /usr/local/bin/docker-compose

# Iniciar y habilitar el servicio de Docker
sudo systemctl start docker
sudo systemctl enable docker

# Clonar el repositorio del proyecto
cd /home/ubuntu
git clone ${repositorio_git}
cd stack-observabilidad-con-prometheus

# Obtener secretos desde AWS Secrets Manager
SECRET_JSON=$(aws secretsmanager get-secret-value \
  --secret-id "${nombre_secreto}" \
  --region "${region_aws}" \
  --query 'SecretString' \
  --output text)

# Extraer credenciales del JSON
EMAIL_TO=$(echo $SECRET_JSON | jq -r '.email_to')
EMAIL_FROM=$(echo $SECRET_JSON | jq -r '.email_from')
EMAIL_USERNAME=$(echo $SECRET_JSON | jq -r '.email_username')
EMAIL_PASSWORD=$(echo $SECRET_JSON | jq -r '.email_password')

# Generar alertmanager.yml con credenciales reales
sed -i "s|PLACEHOLDER_EMAIL_TO|$EMAIL_TO|g" alertmanager/alertmanager.yml
sed -i "s|PLACEHOLDER_EMAIL_FROM|$EMAIL_FROM|g" alertmanager/alertmanager.yml
sed -i "s|PLACEHOLDER_EMAIL_USERNAME|$EMAIL_USERNAME|g" alertmanager/alertmanager.yml
sed -i "s|PLACEHOLDER_EMAIL_PASSWORD|$EMAIL_PASSWORD|g" alertmanager/alertmanager.yml

# Levantar el stack de monitoreo
sudo docker-compose up -d
