PRAGMA foreign_keys = ON;
-- Execute depois de 00-base-fornecida.sql em um banco SQLite vazio.
BEGIN TRANSACTION;

CREATE TABLE ESTACIONAMENTO (
    cod_estacionamento INTEGER PRIMARY KEY,
    nome TEXT NOT NULL,
    endereco TEXT NOT NULL,
    capacidade_maxima INTEGER NOT NULL CHECK (capacidade_maxima > 0)
);

CREATE TABLE FUNCIONARIO (
    cod_funcionario INTEGER PRIMARY KEY,
    nome TEXT NOT NULL
);

CREATE TABLE CLIENTE (
    cod_cliente INTEGER PRIMARY KEY,
    nome TEXT NOT NULL,
    telefone TEXT,
    email TEXT UNIQUE
);

CREATE TABLE VEICULO (
    placa TEXT PRIMARY KEY,
    cod_modelo INTEGER NOT NULL,
    cod_cliente INTEGER,
    FOREIGN KEY (cod_modelo) REFERENCES modelo (cod_modelo),
    FOREIGN KEY (cod_cliente) REFERENCES CLIENTE (cod_cliente)
);

CREATE TABLE TARIFA (
    cod_tarifa INTEGER PRIMARY KEY,
    valor_hora NUMERIC NOT NULL CHECK (valor_hora > 0),
    data_inicio_vigencia TEXT NOT NULL,
    data_fim_vigencia TEXT,
    CHECK (data_fim_vigencia IS NULL OR data_fim_vigencia > data_inicio_vigencia)
);

CREATE TABLE LOJA_CONVENIADA (
    cod_loja INTEGER PRIMARY KEY,
    nome TEXT NOT NULL,
    CNPJ TEXT UNIQUE,
    telefone TEXT
);

CREATE TABLE CONTRATO (
    cod_contrato INTEGER PRIMARY KEY,
    cod_cliente INTEGER NOT NULL,
    placa TEXT NOT NULL,
    data_inicio TEXT NOT NULL,
    data_fim TEXT,
    valor_mensal NUMERIC NOT NULL CHECK (valor_mensal > 0),
    CHECK (data_fim IS NULL OR data_fim > data_inicio),
    FOREIGN KEY (cod_cliente) REFERENCES CLIENTE (cod_cliente),
    FOREIGN KEY (placa) REFERENCES VEICULO (placa)
);

CREATE TABLE ESTADIA (
    cod_estadia INTEGER PRIMARY KEY,
    placa TEXT NOT NULL,
    cod_estacionamento INTEGER NOT NULL,
    cod_funcionario INTEGER NOT NULL,
    cod_tarifa INTEGER,
    cod_loja INTEGER,
    data_hora_entrada TEXT NOT NULL DEFAULT (datetime('now','localtime')),
    data_hora_saida TEXT,
    CHECK (data_hora_saida IS NULL OR data_hora_saida > data_hora_entrada),
    FOREIGN KEY (placa) REFERENCES VEICULO (placa),
    FOREIGN KEY (cod_estacionamento) REFERENCES ESTACIONAMENTO (cod_estacionamento),
    FOREIGN KEY (cod_funcionario) REFERENCES FUNCIONARIO (cod_funcionario),
    FOREIGN KEY (cod_tarifa) REFERENCES TARIFA (cod_tarifa),
    FOREIGN KEY (cod_loja) REFERENCES LOJA_CONVENIADA (cod_loja)
);

CREATE TABLE PAGAMENTO (
    cod_pagamento INTEGER PRIMARY KEY,
    cod_estadia INTEGER NOT NULL UNIQUE,
    cod_funcionario INTEGER NOT NULL,
    valor NUMERIC NOT NULL CHECK (valor > 0),
    forma_pagamento TEXT NOT NULL CHECK (forma_pagamento IN ('dinheiro','débito','crédito','PIX')),
    data_hora_pagamento TEXT NOT NULL,
    FOREIGN KEY (cod_estadia) REFERENCES ESTADIA (cod_estadia),
    FOREIGN KEY (cod_funcionario) REFERENCES FUNCIONARIO (cod_funcionario)
);

CREATE TABLE MENSALIDADE (
    cod_contrato INTEGER NOT NULL,
    competencia TEXT NOT NULL CHECK (length(competencia) = 7 AND substr(competencia,5,1) = '-'),
    data_vencimento TEXT NOT NULL,
    data_pagamento TEXT,
    PRIMARY KEY (cod_contrato, competencia),
    FOREIGN KEY (cod_contrato) REFERENCES CONTRATO (cod_contrato)
);

CREATE TABLE OCORRENCIA (
    cod_ocorrencia INTEGER PRIMARY KEY,
    cod_estadia INTEGER NOT NULL,
    cod_funcionario INTEGER NOT NULL,
    data_hora TEXT NOT NULL,
    tipo TEXT NOT NULL,
    descricao TEXT NOT NULL,
    FOREIGN KEY (cod_estadia) REFERENCES ESTADIA (cod_estadia),
    FOREIGN KEY (cod_funcionario) REFERENCES FUNCIONARIO (cod_funcionario)
);

COMMIT;
