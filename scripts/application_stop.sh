#!/usr/bin/env bash
echo "[ApplicationStop] 기존 Spring Boot 프로세스 종료 확인"

PID=$(pgrep -f "app.jar" || true)
if [ -n "$PID" ]; then
    echo "실행 중인 프로세스(PID: $PID) 종료 중..."
    kill -15 "$PID" || true
    sleep 5
fi