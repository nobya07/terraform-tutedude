#!/bin/bash

apt update -y
apt install docker.io -y

systemctl start docker
systemctl enable docker

until sudo docker info > /dev/null 2>&1; do
  sleep 5
done

sudo docker pull gajendra1/tf-backend:v1

sudo docker run -d \
  --name backend \
  --restart always \
  -p 5000:5000 \
  gajendra1/tf-backend:v1
