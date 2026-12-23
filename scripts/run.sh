
#!/bin/bash
set -euo pipefail

APP_DIR="/opt/team8/bookapp"
AWS_REGION="ap-northeast-2"
PARAMETER_PREFIX="/team8/prod"

export AWS_PAGER=""

# Parameter Store에서 값 조회
get_parameter() {
    local value

    value=$(aws ssm get-parameter \
        --name "$PARAMETER_PREFIX/$1" \
        --with-decryption \
        --region "$AWS_REGION" \
        --query "Parameter.Value" \
        --output text)

    if [[ -z "$value" || "$value" == "None" ]]; then
        echo "파라미터 조회 실패: $1" >&2
        return 1
    fi

    printf '%s' "$value"
}

echo "AWS Parameter Store 환경변수 로드 시작"

# RDS 접속 정보
DB_URL=$(get_parameter DB_URL)
DB_USERNAME=$(get_parameter DB_USERNAME)
DB_PASSWORD=$(get_parameter DB_PASSWORD)

# Google OAuth 접속 정보
GOOGLE_CLIENT_ID=$(get_parameter GOOGLE_CLIENT_ID)
GOOGLE_CLIENT_SECRET=$(get_parameter GOOGLE_CLIENT_SECRET)
GOOGLE_REDIRECT_URI=$(get_parameter GOOGLE_REDIRECT_URI)

# FE, BE 서비스 주소
FRONTEND_URL=$(get_parameter FRONTEND_URL)
BACKEND_URL=$(get_parameter BACKEND_URL)

# ElastiCache(Redis) 접속 정보
REDIS_HOST=$(get_parameter REDIS_HOST)
REDIS_PORT=$(get_parameter REDIS_PORT)

# Spring Boot 환경변수 등록
export DB_URL DB_USERNAME DB_PASSWORD
export GOOGLE_CLIENT_ID GOOGLE_CLIENT_SECRET GOOGLE_REDIRECT_URI
export FRONTEND_URL BACKEND_URL
export REDIS_HOST REDIS_PORT

# AWS 운영 프로필 활성화
export SPRING_PROFILES_ACTIVE=prod

echo "환경변수 로드 완료"
echo "Spring Boot 실행 시작"

exec java -jar "$APP_DIR/app.jar"
