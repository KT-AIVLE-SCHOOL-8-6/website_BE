
#!/bin/bash
set -euo pipefail

APP_DIR="/opt/team8/bookapp"
SERVICE_NAME="team8-bookapp.service"
APP_USER="team8-app"

echo "Spring Boot 서비스 실행 준비"

test -f "$APP_DIR/app.jar"
test -f "$APP_DIR/scripts/run.sh"

# 애플리케이션 전용 계정 생성
if ! id "$APP_USER" > /dev/null 2>&1; then
    useradd --system --no-create-home --shell /usr/sbin/nologin "$APP_USER"
fi

# 파일 접근 권한 설정
chmod 755 "$APP_DIR" "$APP_DIR/scripts"
chmod 644 "$APP_DIR/app.jar"
chmod 755 "$APP_DIR/scripts/run.sh"

# systemd 서비스 등록
cat > "/etc/systemd/system/$SERVICE_NAME" <<EOF
[Unit]
Description=Team8 Book Application
After=network-online.target
Wants=network-online.target

[Service]
Type=simple
User=$APP_USER
WorkingDirectory=$APP_DIR
ExecStart=/bin/bash $APP_DIR/scripts/run.sh
Restart=on-failure
RestartSec=5
NoNewPrivileges=true
StandardOutput=journal
StandardError=journal

[Install]
WantedBy=multi-user.target
EOF

systemctl daemon-reload
systemctl enable "$SERVICE_NAME"
systemctl restart "$SERVICE_NAME"

echo "Spring Boot 서비스 시작 요청 완료"
