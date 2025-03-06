package br.com.posz.psicogestao;

import br.com.posz.psicogestao.application.config.security.JwtConfig;
import lombok.extern.slf4j.Slf4j;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.boot.context.properties.EnableConfigurationProperties;
import org.springframework.context.ConfigurableApplicationContext;

@SpringBootApplication
@EnableConfigurationProperties
@Slf4j
public class PoszPsicoGestaoApplication {

    public static void main(String[] args) {
        ConfigurableApplicationContext applicationContext = SpringApplication.run(PoszPsicoGestaoApplication.class, args);

        log.info(applicationContext.getBean(JwtConfig.class).toString());

    }

}
