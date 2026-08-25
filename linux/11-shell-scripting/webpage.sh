#!/bin/bash

# Update all packages
sudo yum update -y

# Install Apache (httpd) without confirmation prompt
sudo yum install -y httpd

# Start and enable Apache
sudo systemctl start httpd
sudo systemctl enable httpd

# Create a simple HTML file with the dynamic hostname
echo "<html><h1>Welcome to Apache web server on Amazon Linux - $(hostname)!</h1></html>" | sudo tee /var/www/html/index.html > /dev/null

