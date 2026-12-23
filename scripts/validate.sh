
#!/bin/bash
set -euo pipefail

SERVICE_NAME="team8-bookapp.service"
HEALTH_URL="http://localhost:8080/api/health"

echo "Health Check 시작"

for ((i=1; i<=20; i++)); do
    echo "Health Check 시도: $i/20"

    if systemctl is-active --quiet "$SERVICE_NAME" &&
       RESPONSE=$(curl --fail --silent --connect-timeout 2 --max-time 3 "$HEALTH_URL"); then

        if grep -Eq '"status"[[:space:]]*:[[:space:]]*"UP"' <<< "$RESPONSE"; then
            echo "Health Check 성공"
            echo "DR-05: Intentional deployment failure" >&2
            exit 1
        fi
    fi

    sleep 3
done

echo "Health Check 실패" >&2
exit 1
