CREATE TABLE psicologos (
    id UUID PRIMARY KEY,
    nome VARCHAR(255) NOT NULL,
    documento VARCHAR(20) NOT NULL,
    crp VARCHAR(50) UNIQUE NOT NULL,
    data_inicio DATE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    senha VARCHAR(255) NOT NULL
);

CREATE TABLE pacientes (
    id UUID PRIMARY KEY,
    nome VARCHAR(255) NOT NULL,
    documento VARCHAR(20) UNIQUE NOT NULL,
    telefone VARCHAR(20) NOT NULL,
    endereco TEXT NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    data_inicio DATE NOT NULL,
    valor_cobrado DECIMAL(10,2) NOT NULL,
    prontuario TEXT,
    psicologo_id UUID NOT NULL REFERENCES psicologos(id)
);

CREATE TABLE sessoes (
    id UUID PRIMARY KEY,
    data_sessao TIMESTAMP NOT NULL,
    fez_sessao BOOLEAN DEFAULT false,
    link_meet VARCHAR(255),
    paciente_id UUID NOT NULL REFERENCES pacientes(id)
);

CREATE INDEX idx_paciente_psicologo ON pacientes(psicologo_id);
CREATE INDEX idx_sessao_paciente ON sessoes(paciente_id);