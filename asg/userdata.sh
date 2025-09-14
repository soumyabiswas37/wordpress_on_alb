#!/bin/bash

# sudo yum update -y
# sudo yum install httpd -y
sudo echo "Hello from $(hostname)" > /var/www/html/index.html
sudo systemctl restart httpd
sudo systemctl enable httpd