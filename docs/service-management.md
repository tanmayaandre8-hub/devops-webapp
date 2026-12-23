# Service Management

The application is managed by systemd.

## Service Name
devops-webapp

## Service Commands

Start:
sudo systemctl start devops-webapp

Stop:
sudo systemctl stop devops-webapp

Restart:
sudo systemctl restart devops-webapp

Check status:
sudo systemctl status devops-webapp

The service runs under the dedicated webapp user.
Gunicorn listens on 127.0.0.1:5000.
