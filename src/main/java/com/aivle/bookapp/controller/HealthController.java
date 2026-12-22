package com.aivle.bookapp.controller;

import org.springframework.beans.factory.annotation.Value;
import org.springframework.http.CacheControl;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.time.Instant;
import java.util.LinkedHashMap;
import java.util.Map;

@RestController
@RequestMapping("/api")
public class HealthController {

    @Value("${spring.application.name:bookapp}")
    private String serviceName;

    @Value("${app.version}")
    private String version;

    @Value("${app.build-number}")
    private String buildNumber;

    @Value("${app.commit}")
    private String commit;

    @Value("${spring.profiles.active:local}")
    private String environment;

    @GetMapping("/health")
    public ResponseEntity<Map<String, String>> health() {

        Map<String, String> response = new LinkedHashMap<>();

        response.put("status", "UP");
        response.put("service", serviceName);
        response.put("version", version);
        response.put("buildNumber", buildNumber);
        response.put("commit", commit);
        response.put("environment", environment);
        response.put("timestamp", Instant.now().toString());

        return ResponseEntity.ok()
                .cacheControl(CacheControl.noStore())
                .body(response);
    }
}