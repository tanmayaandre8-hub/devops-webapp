# DevOps Web Application

## Project Overview
This is my DevOps End Term Project built using Python Flask and Ubuntu Linux.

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
- logs/ - Monitoring logs

## Run Application
```bash
sudo systemctl start devops-webappcurl
