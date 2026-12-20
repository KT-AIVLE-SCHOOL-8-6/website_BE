#!/usr/bin/env bash
set -e

echo "[BeforeInstall] 배포 대상 디렉토리 생성 및 기존 파일 정리"
mkdir -p /var/www/frontend
mkdir -p /opt/app

# 기존 정적 파일 비우기
rm -rf /var/www/frontend/*