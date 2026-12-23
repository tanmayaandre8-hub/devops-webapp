## Setup Requirements

The setup script should be executed from the project directory. It installs the required Python dependencies, configures the application service, and sets up the Nginx reverse proxy.# Application Deployment

## Server
Ubuntu 24.04 LTS

## Application Server
Gunicorn running on 127.0.0.1:5000.

## Reverse Proxy
Nginx listens on port 80 and forwards requests to Gunicorn.

## Process Management
Systemd manages the application service.

## Health Check
curl http://127.0.0.1/health
