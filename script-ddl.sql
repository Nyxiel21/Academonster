-- script-ddl.sql
-- DDL: criacao do banco, tabelas, chaves, restricoes e indices.
-- Execute uma vez para criar a estrutura e aplicar a evolucao.
-- CREATE TABLE IF NOT EXISTS evita erro se as tabelas ja existirem.
-- IMPORTANTE: a secao ALTER TABLE deve ser executada somente uma vez.

-- Banco de dados: Academia
-- SGBD: MySQL 8.0

CREATE DATABASE IF NOT EXISTS Academia
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

USE Academia;

CREATE TABLE IF NOT EXISTS Aluno (
    codigo_aluno INT AUTO_INCREMENT,
    nome_completo VARCHAR(120) NOT NULL,
    data_nascimento DATE NOT NULL,
    cpf CHAR(11) NOT NULL,
    telefone VARCHAR(20) NOT NULL,
    endereco VARCHAR(200) NOT NULL,
    biometria VARCHAR(100),
    PRIMARY KEY (codigo_aluno),
    CONSTRAINT uq_aluno_cpf UNIQUE (cpf)
);

CREATE TABLE IF NOT EXISTS Professor (
    codigo_professor INT AUTO_INCREMENT,
    nome_completo VARCHAR(120) NOT NULL,
    cpf CHAR(11) NOT NULL,
    telefone VARCHAR(20) NOT NULL,
    especialidade VARCHAR(100) NOT NULL,
    email VARCHAR(120) NOT NULL,
    PRIMARY KEY (codigo_professor),
    CONSTRAINT uq_professor_cpf UNIQUE (cpf),
    CONSTRAINT uq_professor_email UNIQUE (email)
);

CREATE TABLE IF NOT EXISTS Plano (
    codigo_plano INT AUTO_INCREMENT,
    nome_plano VARCHAR(80) NOT NULL,
    descricao VARCHAR(250) NOT NULL,
    valor_mensal DECIMAL(10,2) NOT NULL,
    duracao_meses INT NOT NULL,
    PRIMARY KEY (codigo_plano),
    CONSTRAINT uq_plano_nome UNIQUE (nome_plano),
    CONSTRAINT ck_plano_valor CHECK (valor_mensal >= 0),
    CONSTRAINT ck_plano_duracao CHECK (duracao_meses > 0)
);

CREATE TABLE IF NOT EXISTS Matricula (
    codigo_matricula INT AUTO_INCREMENT,
    codigo_aluno INT NOT NULL,
    codigo_plano INT NOT NULL,
    data_inicio DATE NOT NULL,
    data_termino DATE NOT NULL,
    status ENUM('Ativa', 'Cancelada', 'Concluida') NOT NULL DEFAULT 'Ativa',
    PRIMARY KEY (codigo_matricula),
    CONSTRAINT fk_matricula_aluno
        FOREIGN KEY (codigo_aluno) REFERENCES Aluno(codigo_aluno),
    CONSTRAINT fk_matricula_plano
        FOREIGN KEY (codigo_plano) REFERENCES Plano(codigo_plano),
    CONSTRAINT ck_matricula_datas CHECK (data_termino >= data_inicio)
);

CREATE TABLE IF NOT EXISTS Treino (
    codigo_treino INT AUTO_INCREMENT,
    codigo_professor INT NOT NULL,
    codigo_matricula INT NOT NULL,
    nome_treino VARCHAR(100) NOT NULL,
    objetivo VARCHAR(250) NOT NULL,
    data_criacao DATE NOT NULL,
    PRIMARY KEY (codigo_treino),
    CONSTRAINT fk_treino_professor
        FOREIGN KEY (codigo_professor) REFERENCES Professor(codigo_professor),
    CONSTRAINT fk_treino_matricula
        FOREIGN KEY (codigo_matricula) REFERENCES Matricula(codigo_matricula)
);

CREATE TABLE IF NOT EXISTS Pagamento (
    codigo_pagamento INT AUTO_INCREMENT,
    codigo_matricula INT NOT NULL,
    valor DECIMAL(10,2) NOT NULL,
    data_vencimento DATE NOT NULL,
    data_pagamento DATE,
    situacao ENUM('Pendente', 'Pago', 'Atrasado', 'Cancelado') NOT NULL DEFAULT 'Pendente',
    forma_pagamento ENUM('Pix', 'Cartao', 'Dinheiro', 'Transferencia') NOT NULL,
    PRIMARY KEY (codigo_pagamento),
    CONSTRAINT fk_pagamento_matricula
        FOREIGN KEY (codigo_matricula) REFERENCES Matricula(codigo_matricula),
    CONSTRAINT ck_pagamento_valor CHECK (valor >= 0)
);

CREATE TABLE IF NOT EXISTS AvaliacaoFisica (
    codigo_avaliacao INT AUTO_INCREMENT,
    codigo_aluno INT NOT NULL,
    codigo_professor INT NOT NULL,
    data_avaliacao DATE NOT NULL,
    peso_kg DECIMAL(5,2) NOT NULL,
    altura_m DECIMAL(3,2) NOT NULL,
    observacoes VARCHAR(250),
    PRIMARY KEY (codigo_avaliacao),
    CONSTRAINT fk_avaliacao_aluno
        FOREIGN KEY (codigo_aluno) REFERENCES Aluno(codigo_aluno),
    CONSTRAINT fk_avaliacao_professor
        FOREIGN KEY (codigo_professor) REFERENCES Professor(codigo_professor),
    CONSTRAINT ck_avaliacao_peso CHECK (peso_kg > 0),
    CONSTRAINT ck_avaliacao_altura CHECK (altura_m > 0)
);

CREATE TABLE IF NOT EXISTS Presenca (
    codigo_presenca INT AUTO_INCREMENT,
    codigo_matricula INT NOT NULL,
    codigo_treino INT NOT NULL,
    data_hora_entrada DATETIME NOT NULL,
    data_hora_saida DATETIME,
    observacao VARCHAR(200),
    PRIMARY KEY (codigo_presenca),
    CONSTRAINT fk_presenca_matricula
        FOREIGN KEY (codigo_matricula) REFERENCES Matricula(codigo_matricula),
    CONSTRAINT fk_presenca_treino
        FOREIGN KEY (codigo_treino) REFERENCES Treino(codigo_treino),
    CONSTRAINT ck_presenca_horarios
        CHECK (data_hora_saida IS NULL OR data_hora_saida >= data_hora_entrada)
);


-- =========================================================
-- ETAPA 1: EVOLUCAO DA ESTRUTURA DO BANCO (DDL)
-- =========================================================

-- Regra de negocio: a academia precisa manter um contato digital dos alunos
-- e registrar quando os dados cadastrais foram atualizados.
-- ADD COLUMN cria novas colunas. DEFAULT define um valor inicial automatico.
ALTER TABLE Aluno
    ADD COLUMN email VARCHAR(120) NULL,
    ADD COLUMN data_ultima_atualizacao DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP;

-- Regra de negocio: a secretaria precisa registrar observacoes especificas
-- de cada matricula, sem deixar os registros antigos sem preenchimento.
-- NOT NULL impede valor nulo e DEFAULT preenche matriculas ja existentes.
ALTER TABLE Matricula
    ADD COLUMN observacao VARCHAR(250) NOT NULL DEFAULT 'Sem observacoes';

-- Regra de negocio: enderecos podem conter complementos e referencias maiores.
-- MODIFY COLUMN altera o tipo/tamanho de uma coluna ja existente.
ALTER TABLE Aluno
    MODIFY COLUMN endereco VARCHAR(300) NOT NULL;

-- Recursos adicionais usados neste arquivo:
-- IF NOT EXISTS evita recriar banco/tabelas que ja existem.
-- AUTO_INCREMENT gera identificadores automaticamente.
-- DATE e DATETIME armazenam datas e data/horario.
-- DECIMAL armazena valores numericos com casas decimais.
-- ENUM limita os valores aceitos a uma lista.
-- CHECK valida uma condicao antes de aceitar o registro.
-- FOREIGN KEY relaciona tabelas e protege os vinculos entre registros.
-- UNIQUE impede valores repetidos; DEFAULT define um valor automatico.
