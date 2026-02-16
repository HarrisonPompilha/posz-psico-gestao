package br.com.posz.psicogestao.application.config.security;

import org.springframework.boot.context.properties.ConfigurationProperties;

import java.time.Duration;

@ConfigurationProperties(prefix = "jwt")
public record JwtConfig(String secret, Duration expiration) {
}
