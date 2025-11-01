#!/bin/bash

# EC2 Instance Setup Script
# Run this on your EC2 instance after launching

echo "🚀 Setting up EC2 instance for CI/CD deployment..."

# Update system
sudo apt update && sudo apt upgrade -y

# Install Docker
curl -fsSL https://get.docker.com -o get-docker.sh
sudo sh get-docker.sh
sudo usermod -aG docker $USER

# Install Nginx
sudo apt install nginx -y

# Configure Nginx as reverse proxy
sudo tee /etc/nginx/sites-available/my-web-app > /dev/null <<EOL
server {
    listen 80;
    server_name your-domain.com;  # Replace with your domain or EC2 IP

    location / {
        proxy_pass http://localhost:5000;
        proxy_set_header Host \$host;
        proxy_set_header X-Real-IP \$remote_addr;
        proxy_set_header X-Forwarded-For \$proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto \$scheme;
        
        # Health check endpoint
        proxy_connect_timeout 5s;
        proxy_send_timeout 5s;
        proxy_read_timeout 5s;
    }

    # Health check for load balancers
    location /health {
        proxy_pass http://localhost:5000/health;
        access_log off;
    }
}
EOL

# Enable the site
sudo ln -sf /etc/nginx/sites-available/my-web-app /etc/nginx/sites-enabled/
sudo rm -f /etc/nginx/sites-enabled/default

# Test and reload Nginx
sudo nginx -t && sudo systemctl reload nginx

# Enable services to start on boot
sudo systemctl enable nginx
sudo systemctl enable docker

# Create docker group and add user
sudo groupadd -f docker
sudo usermod -aG docker $USER

echo "✅ EC2 setup complete!"
echo "📝 Don't forget to:"
echo "   1. Configure security group to allow HTTP (port 80) and SSH (port 22)"
echo "   2. Update the server_name in Nginx config with your domain/IP"
echo "   3. Restart your session to apply docker group changes"
echo "   4. Add your secrets to GitHub repository settings"