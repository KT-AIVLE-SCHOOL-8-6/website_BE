
#!/bin/bash
set -euo pipefail

SERVICE_NAME="team8-bookapp.service"

echo "기존 Spring Boot 서비스 확인"

if systemctl cat "$SERVICE_NAME" > /dev/null 2>&1; then
    systemctl stop "$SERVICE_NAME"
    echo "기존 서비스 중지 완료"
else
    echo "기존 서비스 없음"
fi
