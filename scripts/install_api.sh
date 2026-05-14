#!/bin/bash

set -e

sudo dnf update -y

sudo dnf install -y docker git

sudo curl -L "https://github.com/docker/compose/releases/latest/download/docker-compose-$(uname -s)-$(uname -m)" \
-o /usr/local/bin/docker-compose

sudo chmod +x /usr/local/bin/docker-compose

sudo systemctl enable docker
sudo systemctl start docker

sudo usermod -aG docker ec2-user

git clone https://github.com/JSeb2207/Web27Reposterie.git /home/ec2-user/app

chown -R ec2-user:ec2-user /home/ec2-user/app

sudo docker build \
-t reposteria-api \
-f /home/ec2-user/app/api/Dockerfile \
/home/ec2-user/app

sleep 30

sudo docker run -d \
--restart=always \
--name reposteria-api \
-p 80:8000 \
-e MONGO_URL="mongodb://admin:password123@${mongodb_ip}:27017/reposteria?authSource=admin" \
-e RABBITMQ_HOST="${rabbitmq_ip}" \
-e RABBITMQ_USER="admin" \
-e RABBITMQ_PASSWORD="password123" \
reposteria-api