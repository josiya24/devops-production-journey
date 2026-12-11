# Stage 04: Containerization with Docker & Docker Compose

## Objective
Package the Python backend service and Nginx reverse proxy into isolated, reproducible Docker containers orchestrated via Docker Compose.

## Architecture & Security Decisions
- Minimal Base Images: Uses `python:3.12-slim` and `nginx:alpine` to reduce image size and attack surface.
- Non-Root Container Execution: Runs the Python application inside the container as an unprivileged `appuser` instead of root.
- Private Bridge Network (`backend-net`): The `web-app` container exposes zero ports to the host machine; only `nginx-proxy` publishes a port (`8080:80`), communicating with `web-app` internally via Docker DNS.

## How to Run
    docker compose -f stage-04-docker-containers/docker-compose.yml up -d --build

## Verification
    docker ps
    curl http://localhost:8080/health
