# Stage 03: Systemd Daemon Management & Bash Self-Healing

## Objective
Transition the Python application from a manual foreground process into a persistent background systemd service and automate endpoint health monitoring with a Bash watchdog scheduled via cron.


- Service Lifecycle Management: Configured `devops-app.service` with `Restart=always` and `WantedBy=multi-user.target` for automatic boot startup and crash recovery.
- Non-Root Application Execution: Runs the Python daemon under the unprivileged `josiya` user instead of `root` to minimize privilege escalation risk.
- End-to-End Health Probing: Monitors `http://127.0.0.1/health` through Nginx rather than checking only the process ID, catching hung processes and reverse proxy failures.


- `devops-app.service`: Systemd unit definition for background daemon execution.
- `health-check.sh`: Bash watchdog verifying HTTP 200 status, logging CPU/memory/disk metrics, and triggering automatic restarts.
- `devops-watchdog.cron`: Scheduled `/etc/cron.d/` job executing the health check every 5 minutes.


    sudo systemctl status devops-app
    sudo ./health-check.sh
    cat /var/log/devops-health-watchdog.log
