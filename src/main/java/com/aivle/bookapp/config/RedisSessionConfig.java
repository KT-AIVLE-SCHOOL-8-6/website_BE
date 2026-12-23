package com.aivle.bookapp.config;

import org.springframework.context.annotation.Configuration;
import org.springframework.context.annotation.Profile;
import org.springframework.session.data.redis.config.annotation.web.http.EnableRedisHttpSession;

@Configuration
//EC2 운영 서버(prod)에서만 Redis 세션이 켜지고 로컬 환경은 유지
@Profile("prod")
//@EnableRedisHttpSession이 직접 SessionRepositoryFilter를 등록
@EnableRedisHttpSession(redisNamespace = "team8:session")
public class RedisSessionConfig {
}