[![DevOps Production Journey CI](https://github.com/josiya24/devops-production-journey/actions/workflows/ci-cd.yml/badge.svg)](https://github.com/josiya24/devops-production-journey/actions/workflows/ci-cd.yml)

# DevOps Production Journey: From Localhost to Automated Infrastructure

A progressive, hands-on DevOps engineering repository demonstrating how a raw Python web service is hardened, proxied, automated, containerized, and deployed using production best practices.

## Architecture Evolution
Client (Port 80/443) -> UFW Firewall -> Nginx Reverse Proxy -> Target Python App (127.0.0.1:8000)

## Stage Tracker
- [x] **Stage 01: Linux Security & Baseline App** — Localhost-bound Python HTTP service and default-deny UFW firewall configuration.
- [x] **Stage 02: Nginx Reverse Proxy** — Traffic routing, header forwarding, and custom access/error logging.
- [x] **Stage 03: Bash - [ ] **Stage 03: Bash & Systemd Automation** Systemd Automation** — Background daemon management and automated health-check self-healing.
- [x] **Stage 04: Docker - [ ] **Stage 04: Docker & Docker Compose** Docker Compose** — Multi-container isolation for the app and Nginx proxy.
- [x] **Stage 05: CI/CD Pipeline** — Automated linting, container builds, and testing via GitHub Actions.
- [ ] **Stage 06: Terraform IaC** — Declarative infrastructure provisioning.
