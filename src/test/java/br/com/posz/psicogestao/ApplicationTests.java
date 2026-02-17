package br.com.posz.psicogestao;

import org.junit.jupiter.api.Test;

import static org.assertj.core.api.Assertions.assertThat;

class ApplicationTests {
    @Test
    void shouldLoadBaseClass() {
        assertThat(Application.class).isNotNull();
    }

}
