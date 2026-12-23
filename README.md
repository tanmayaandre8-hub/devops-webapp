# DevOps Web Application

## Project Overview
This DevOps End Term Project demonstrates deployment of a Flask web application using Ubuntu, Gunicorn, and Nginx.

## Technologies Used
- Ubuntu 24.04
- Python 3
- Flask
- Gunicorn
- Nginx
- Systemd
- UFW Firewall
- Git and GitHub
- Bash scripting

## Application Features
- Homepage route (/)
- Health monitoring route (/health)
- Gunicorn application server
- Nginx reverse proxy
- SSH key authentication
- Firewall security
- Automated monitoring script
- Automated setup script

## Project Structure
- app/ - Flask application
- config/ - Configuration files
- scripts/ - Automation scripts
- docs/ - Project documentation

## Run Application
sudo systemctl start devops-webapp

## Health Check
curl http://127.0.0.1/health
