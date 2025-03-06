CREATE DATABASE psicogestao;

CREATE TABLE psicologo (
                        id UUID PRIMARY KEY,
                        crp VARCHAR(50) UNIQUE NOT NULL,
                        nome VARCHAR(255) NOT NULL,
                        data_inicio DATE NOT NULL,
                        quantidade_pacientes INT DEFAULT 0,
                        email VARCHAR(255) UNIQUE NOT NULL,
                        password VARCHAR(255) NOT NULL
);

CREATE TABLE paciente (
                       id UUID PRIMARY KEY,
                       nome VARCHAR(255) NOT NULL,
                       cpf VARCHAR(14) UNIQUE NOT NULL,
                       telefone VARCHAR(20),
                       email VARCHAR(255),
                       valor_cobrado DECIMAL(10,2),
                       psicologo_id UUID REFERENCES psicologos(id)
);

CREATE TABLE sessoe (
                     id UUID PRIMARY KEY,
                     data_sessao TIMESTAMP NOT NULL,
                     fez_sessao BOOLEAN DEFAULT false,
                     paciente_id UUID REFERENCES pacientes(id),
                     link_meet VARCHAR(255)
);