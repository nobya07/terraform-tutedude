#!/bin/bash

apt update -y
apt install docker.io -y

systemctl start docker
systemctl enable docker

# Wait until Docker is ready
until sudo docker info > /dev/null 2>&1; do
  sleep 5
done

# Pull Images from DockerHub
sudo docker pull gajendra1/tf-backend:v1
sudo docker pull gajendra1/tf-frontend:v1

# Run Backend Container (Port 5000)
sudo docker run -d \
  --name backend \
  --restart always \
  -p 5000:5000 \
  gajendra1/tf-backend:v1

# Run Frontend Container (Port 3000)
sudo docker run -d \
  --name frontend \
  --restart always \
  -p 3000:3000 \
  gajendra1/tf-frontend:v1
