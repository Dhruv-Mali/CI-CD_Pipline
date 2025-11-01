#!/bin/bash

# Simple deployment script
echo "🚀 Starting deployment..."

# Pull latest changes
git pull origin main

# Build and start containers
docker-compose down
docker-compose build --no-cache
docker-compose up -d

# Wait for services to start
sleep 10

# Health check
if curl -f http://localhost/health; then
    echo "✅ Deployment successful"
else
    echo "❌ Deployment failed"
    exit 1
fi

echo "🎉 Deployment completed!"