package br.com.posz.psicogestao;

import br.com.posz.psicogestao.application.config.security.JwtConfig;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.boot.context.properties.EnableConfigurationProperties;
import org.springframework.context.ConfigurableApplicationContext;

@SpringBootApplication
@EnableConfigurationProperties(JwtConfig.class)
public class PoszPsicoGestaoApplication {

    public static void main(String[] args) {
        ConfigurableApplicationContext context = SpringApplication.run(PoszPsicoGestaoApplication.class, args);
        context.getBean(JwtConfig.class);
    }
}
