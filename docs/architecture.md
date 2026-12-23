# System Architecture

The application uses the following architecture:

1. User sends an HTTP request.
2. Nginx receives the request on port 80.
3. Nginx forwards the request to Gunicorn.
4. Gunicorn runs the Flask application.
5. Flask returns the response.
6. Nginx sends the response to the user.

## Components

- Ubuntu 24.04: Operating system
- Nginx: Reverse proxy
- Gunicorn: Application server
- Flask: Web framework
- Systemd: Process management
- UFW: Firewall

