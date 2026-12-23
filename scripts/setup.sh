#!/bin/bash
set -e

APP_DIR="/opt/devops-webapp"
APP_USER="webapp"

echo "Starting DevOps application setup..."

if [ "$EUID" -ne 0 ]; then
    echo "Please run this script using sudo."
    exit 1
fi

apt update
apt install -y python3-venv python3-pip nginx curl

id "$APP_USER" &>/dev/null || useradd --system --create-home --shell /usr/sbin/nologin "$APP_USER"

mkdir -p "$APP_DIR" "$APP_DIR/logs"

cp -r app "$APP_DIR/"
cp -r config "$APP_DIR/" 2>/dev/null || true

python3 -m venv "$APP_DIR/venv"

"$APP_DIR/venv/bin/pip" install flask gunicorn

chown -R "$APP_USER:$APP_USER" "$APP_DIR"

cat > /etc/systemd/system/devops-webapp.service <<'SERVICE'
[Unit]
Description=DevOps Web Application
After=network.target

[Service]
User=webapp
Group=webapp
WorkingDirectory=/opt/devops-webapp
ExecStart=/opt/devops-webapp/venv/bin/gunicorn --workers 3 --bind 127.0.0.1:5000 app.app:app
Restart=always

[Install]
WantedBy=multi-user.target
SERVICE

cat > /etc/nginx/sites-available/devops-webapp <<'NGINX'
server {
    listen 80;
    server_name _;

    location / {
        proxy_pass http://127.0.0.1:5000;
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto $scheme;
    }
}
NGINX

ln -sfn /etc/nginx/sites-available/devops-webapp /etc/nginx/sites-enabled/devops-webapp

nginx -t
systemctl daemon-reload
systemctl enable --now devops-webapp
systemctl reload nginx

echo "DevOps application setup completed successfully!"
