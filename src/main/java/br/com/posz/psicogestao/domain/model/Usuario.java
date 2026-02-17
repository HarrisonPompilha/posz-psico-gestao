package br.com.posz.psicogestao.domain.model;

import br.com.posz.psicogestao.domain.model.enums.Role;
import br.com.posz.psicogestao.domain.model.enums.StatusUsuario;
import jakarta.persistence.*;
import lombok.Getter;
import lombok.Setter;
import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;
import org.springframework.data.annotation.CreatedDate;
import org.springframework.data.annotation.LastModifiedDate;

import java.time.LocalDateTime;
import java.util.Set;
import java.util.UUID;

@Entity(name = "usuario")
@Getter
@Setter
public class Usuario {
    @Id
    private UUID id;

    private String nome;
    private String email;
    private String senha;
    private String telefone;
    private String cpf;
    private StatusUsuario status;
    private Boolean emailConfirmado;
    private String tokenAtivacao;
    private String ativadoEm;

    @ElementCollection(fetch = FetchType.EAGER)
    @Enumerated(EnumType.STRING)
    private Set<Role> roles;

    @CreatedDate
    private LocalDateTime createdAt;
    @LastModifiedDate
    private LocalDateTime updatedAt;

    @Override
    public String toString() {
        return ToStringBuilder.reflectionToString(this, ToStringStyle.JSON_STYLE);
    }
}
