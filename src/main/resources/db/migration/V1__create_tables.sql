CREATE TYPE status_usuario AS ENUM ('PENDENTE', 'ATIVO', 'BLOQUEADO', 'DELETADO');

CREATE TABLE usuario
(
    id               UUID PRIMARY KEY             DEFAULT uuidv7(),
    nome             VARCHAR(255)        NOT NULL,
    email            VARCHAR(255) UNIQUE NOT NULL,
    password         VARCHAR(255)        NOT NULL,
    telefone         VARCHAR(20),
    cpf              VARCHAR(11),
    status           status_usuario      NOT NULL DEFAULT 'pendente',
    email_confirmado BOOLEAN                      DEFAULT FALSE,
    token_ativacao   TEXT,
    ativado_em       timestamptz,
    created_at       timestamptz                  DEFAULT CURRENT_TIMESTAMP,
    updated_at       timestamptz                  DEFAULT CURRENT_TIMESTAMP,
    role             VARCHAR(20)         NOT NULL CHECK (role IN ('ADMIN', 'PSICOLOGO', 'PACIENTE'))
);

CREATE TABLE psicologo
(
    id         UUID PRIMARY KEY DEFAULT uuidv7(),
    usuario_id UUID UNIQUE        NOT NULL REFERENCES usuario (id) ON DELETE CASCADE,
    crp        VARCHAR(50) UNIQUE NOT NULL,
    valor_base DECIMAL(10, 2),
    created_at timestamptz      DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz      DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE paciente
(
    id         UUID PRIMARY KEY DEFAULT uuidv7(),
    usuario_id UUID UNIQUE NOT NULL REFERENCES usuario (id) ON DELETE CASCADE
);

CREATE TABLE agenda_psicologo
(
    id            UUID PRIMARY KEY  DEFAULT uuidv7(),
    valor_cobrado DECIMAL(10, 2),
    psicologo_id  UUID     NOT NULL REFERENCES psicologo (id) ON DELETE CASCADE,
    paciente_id   UUID     NOT NULL REFERENCES paciente (id) ON DELETE RESTRICT,
    dia_semana    SMALLINT NOT NULL CHECK (dia_semana BETWEEN 0 AND 6),
    hora_inicio   TIME     NOT NULL,
    hora_fim      TIME     NOT NULL,
    ativo         BOOLEAN  NOT NULL DEFAULT true,
    CHECK (hora_fim > hora_inicio),
    UNIQUE (psicologo_id, paciente_id, dia_semana, hora_inicio, hora_fim)
);

CREATE TABLE prontuario
(
    id            UUID PRIMARY KEY     DEFAULT uuidv7(),
    psicologo_id  UUID        NOT NULL REFERENCES psicologo (id) ON DELETE CASCADE,
    paciente_id   UUID        NOT NULL REFERENCES paciente (id) ON DELETE CASCADE,
    data_registro timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    anotacoes     TEXT        NOT NULL
);

CREATE TABLE sessao
(
    id                UUID PRIMARY KEY DEFAULT uuidv7(),
    data_sessao       timestamptz NOT NULL,
    paciente_presente BOOLEAN          DEFAULT false,
    psicologo_id      UUID        NOT NULL REFERENCES psicologo (id),
    paciente_id       UUID        NOT NULL REFERENCES paciente (id)
);
