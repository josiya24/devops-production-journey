# Stage 01: Baseline Application & Linux Firewall Security

## Objective
Establish a target backend service bound strictly to localhost and lock down host network access using UFW (Uncomplicated Firewall) with a default-deny security policy.

## Architecture & Security Decisions
- Localhost Binding (127.0.0.1:8000): The Python application listens only on the loopback interface, preventing direct external network access.
- Default-Deny Inbound Policy: All unsolicited incoming traffic is dropped by default (ufw default deny incoming).
- Explicit Port Allowlisting: Only essential ports are opened:
  - 22/tcp (SSH) for remote administration
  - 80/tcp (HTTP) & 443/tcp (HTTPS) for future Nginx reverse proxy traffic

## How to Run
    chmod +x firewall-setup.sh
    ./firewall-setup.sh
    python3 ../app/app.py

## Verification
    sudo ufw status numbered
    curl http://127.0.0.1:8000/health
