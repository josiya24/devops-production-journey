# Stage 02: Nginx Reverse Proxy & Traffic Routing

## Objective
Place Nginx in front of the localhost-bound Python application to handle incoming HTTP traffic on port 80, forward client headers, and record dedicated access/error logs.

## Traffic Flow
Client -> UFW (Port 80) -> Nginx Reverse Proxy -> Python Backend (127.0.0.1:8000)

## Key DevOps Practices Applied
- Header Forwarding: Preserves original client IP and host headers (X-Real-IP, X-Forwarded-For) so the backend sees real request metadata instead of 127.0.0.1.
- Pre-Reload Syntax Validation: Uses `nginx -t` before `systemctl reload nginx` to prevent broken configurations from taking down the web server.
- Isolated Logging: Separates application proxy logs (`/var/log/nginx/devops_app_access.log`) from global server logs for faster debugging.

## How to Deploy
    sudo cp app-proxy.conf /etc/nginx/sites-available/devops-app
    sudo ln -sf /etc/nginx/sites-available/devops-app /etc/nginx/sites-enabled/devops-app
    sudo rm -f /etc/nginx/sites-enabled/default
    sudo nginx -t && sudo systemctl reload nginx

## Verification
    curl -i http://localhost/health
    sudo tail -n 5 /var/log/nginx/devops_app_access.log
