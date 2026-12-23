# Networking and Security

## SSH Security
- SSH key authentication enabled.
- Password authentication disabled.
- SSH runs on port 22.

## Firewall
UFW is enabled with the following rules:
- Port 22: SSH
- Port 80: HTTP
- Port 443: HTTPS

## Network Testing
- HTTP tested using curl.
- DNS tested using getent.
- Connectivity tested using ping.
