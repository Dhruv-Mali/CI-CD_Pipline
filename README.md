# CI/CD Pipeline Project

A complete CI/CD pipeline implementation using GitHub Actions, Docker, and AWS EC2.

## Features

- Flask web application
- Docker containerization
- Nginx reverse proxy
- GitHub Actions CI/CD
- AWS EC2 deployment
- Health checks and monitoring

## Quick Start

1. Clone the repository
2. Copy `.env.example` to `.env` and configure
3. Run with Docker Compose:
   ```bash
   docker-compose up -d
   ```

## Deployment

The application automatically deploys to staging/production when code is pushed to respective branches.

## Architecture

- **Frontend**: Flask web application
- **Reverse Proxy**: Nginx
- **Containerization**: Docker
- **Orchestration**: Docker Compose
- **CI/CD**: GitHub Actions
- **Hosting**: AWS EC2