#!/bin/bash
set -e
yum update -y
yum install -y nginx
systemctl enable nginx
systemctl start nginx
echo "<h1>Hello from Eslam DevOps 🚀</h1>" > /usr/share/nginx/html/index.html
