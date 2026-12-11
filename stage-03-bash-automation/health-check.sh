

HEALTH_URL="http://127.0.0.1/health"
SERVICE_NAME="devops-app"
LOG_FILE="/var/log/devops-health-watchdog.log"
TIMESTAMP=$(date "+%Y-%m-%d %H:%M:%S")


HTTP_STATUS=$(curl -s -o /dev/null -w "%{http_code}" --max-time 5 "$HEALTH_URL")


MEM_USED=$(free -m | awk '/Mem:/ {printf "%.1f%%", $3/$2 * 100}')
DISK_USED=$(df -h / | awk 'NR==2 {print $5}')

if [ "$HTTP_STATUS" -eq 200 ]; then
    echo "[$TIMESTAMP] OK | HTTP: $HTTP_STATUS | Memory: $MEM_USED | Disk: $DISK_USED" >> "$LOG_FILE"
else
    echo "[$TIMESTAMP] ALERT | HTTP: $HTTP_STATUS | Restarting $SERVICE_NAME..." >> "$LOG_FILE"
    systemctl restart "$SERVICE_NAME"
    sleep 2
    NEW_STATUS=$(curl -s -o /dev/null -w "%{http_code}" --max-time 5 "$HEALTH_URL")
    echo "[$TIMESTAMP] RECOVERY | Post-restart HTTP: $NEW_STATUS" >> "$LOG_FILE"
fi
