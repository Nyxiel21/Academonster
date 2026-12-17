-- DML: povoamento inicial, atualizacoes e exclusoes controladas.
-- INSERT IGNORE evita duplicacao por chaves primarias ou UNIQUE.
-- Execute o povoamento inicial depois do script-ddl.sql.
-- Execute os UPDATEs somente depois das investigacoes no DQL.
-- Execute o INSERT de teste antes de investigar esses registros no DQL.
-- Execute o DELETE somente depois da investigacao e verificacao das dependencias.

USE Academia;

-- Povoamento de dados com narrativa cronologica de uma academia.
-- Execute depois do script-ddl.sql.

-- Cenario 1: Preparacao da academia e cadastro dos planos.
-- Antes da inauguracao, a gerencia define cinco opcoes de planos para atender
-- alunos que procuram desde musculacao basica ate acompanhamento completo.
INSERT IGNORE INTO Plano
    (codigo_plano, nome_plano, descricao, valor_mensal, duracao_meses)
VALUES
    (1, 'Essencial', 'Acesso a musculacao em horario comercial', 89.90, 1),
    (2, 'Trimestral', 'Musculacao com contrato de tres meses', 79.90, 3),
    (3, 'Semestral', 'Musculacao com contrato de seis meses', 74.90, 6),
    (4, 'Funcional', 'Musculacao e aulas de treinamento funcional', 119.90, 1),
    (5, 'Completo', 'Musculacao, funcional e acompanhamento', 149.90, 1);

-- Cenario 2: Contratacao e cadastro da equipe.
-- Antes de receber os alunos, a academia cadastra profissionais de diferentes
-- especialidades para orientar os treinos e realizar avaliacoes fisicas.
INSERT IGNORE INTO Professor
    (codigo_professor, nome_completo, cpf, telefone, especialidade, email)
VALUES
    (1, 'Carlos Henrique Souza', '11122233301', '84991001001', 'Musculacao', 'carlos@academia.com'),
    (2, 'Ana Paula Oliveira', '11122233302', '84991001002', 'Treinamento funcional', 'ana@academia.com'),
    (3, 'Marcos Vinicius Lima', '11122233303', '84991001003', 'Condicionamento fisico', 'marcos@academia.com'),
    (4, 'Juliana Ferreira Costa', '11122233304', '84991001004', 'Alongamento', 'juliana@academia.com'),
    (5, 'Roberto Alves Santos', '11122233305', '84991001005', 'Musculacao', 'roberto@academia.com');

-- Cenario 3: Primeiro dia de funcionamento e cadastro dos alunos.
-- Cinco pessoas se inscrevem na inauguracao, informando seus dados pessoais
-- e contatos para que a equipe possa criar suas matriculas.
INSERT IGNORE INTO Aluno
    (codigo_aluno, nome_completo, data_nascimento, cpf, telefone, endereco, biometria)
VALUES
    (1, 'Joao Pedro Silva', '2005-04-12', '22233344401', '84992002001', 'Rua das Flores, 120, Centro', 'BIO-ALU-001'),
    (2, 'Maria Eduarda Santos', '2004-08-20', '22233344402', '84992002002', 'Rua Sao Jose, 45, Centro', 'BIO-ALU-002'),
    (3, 'Lucas Gabriel Costa', '2003-02-15', '22233344403', '84992002003', 'Avenida Central, 300', 'BIO-ALU-003'),
    (4, 'Beatriz Almeida Rocha', '2006-11-03', '22233344404', '84992002004', 'Rua do Sol, 88', 'BIO-ALU-004'),
    (5, 'Pedro Henrique Melo', '2002-06-27', '22233344405', '84992002005', 'Rua Nova, 510', 'BIO-ALU-005');

-- Cenario 4: Formalizacao das matriculas.
-- Depois do cadastro, cada aluno escolhe um plano. A secretaria registra
-- a data de inicio, a previsao de termino e a situacao inicial da matricula.
INSERT IGNORE INTO Matricula
    (codigo_matricula, codigo_aluno, codigo_plano, data_inicio, data_termino, status)
VALUES
    (1, 1, 2, '2026-11-01', '2027-01-31', 'Ativa'),
    (2, 2, 5, '2026-11-01', '2026-11-30', 'Ativa'),
    (3, 3, 3, '2026-11-02', '2027-05-01', 'Ativa'),
    (4, 4, 4, '2026-11-03', '2026-12-02', 'Ativa'),
    (5, 5, 1, '2026-11-04', '2026-12-03', 'Ativa');

-- Cenario 5: Avaliacoes fisicas iniciais.
-- Na primeira semana, os professores registram medidas e observacoes iniciais
-- para acompanhar a evolucao dos alunos ao longo do periodo de matricula.
INSERT IGNORE INTO AvaliacaoFisica
    (codigo_avaliacao, codigo_aluno, codigo_professor, data_avaliacao,
     peso_kg, altura_m, observacoes)
VALUES
    (1, 1, 1, '2026-11-05', 68.50, 1.72, 'Avaliacao inicial e adaptacao a musculacao'),
    (2, 2, 2, '2026-11-05', 59.20, 1.64, 'Foco em condicionamento e mobilidade'),
    (3, 3, 3, '2026-11-06', 81.00, 1.80, 'Acompanhamento de resistencia fisica'),
    (4, 4, 4, '2026-11-06', 55.80, 1.60, 'Avaliacao inicial e orientacao de alongamento'),
    (5, 5, 5, '2026-11-07', 75.30, 1.76, 'Adaptacao e orientacao de exercicios');

-- Cenario 6: Elaboracao dos treinos personalizados.
-- Com as matriculas ativas e as avaliacoes concluidas, os professores montam
-- um treino adequado ao objetivo informado por cada aluno.
INSERT IGNORE INTO Treino
    (codigo_treino, codigo_professor, codigo_matricula,
     nome_treino, objetivo, data_criacao)
VALUES
    (1, 1, 1, 'Treino A - Adaptacao', 'Desenvolver resistencia e aprender a execucao correta', '2026-11-07'),
    (2, 2, 2, 'Circuito Funcional', 'Melhorar o condicionamento geral', '2026-11-07'),
    (3, 3, 3, 'Treino de Resistencia', 'Aprimorar resistencia muscular', '2026-11-08'),
    (4, 4, 4, 'Mobilidade e Alongamento', 'Trabalhar mobilidade e flexibilidade', '2026-11-08'),
    (5, 5, 5, 'Treino B - Geral', 'Desenvolver forca com execucao orientada', '2026-11-09');

-- Cenario 7: Registro dos pagamentos das primeiras mensalidades.
-- A secretaria registra os valores, vencimentos, formas de pagamento e
-- situacoes financeiras correspondentes a cada matricula.
INSERT IGNORE INTO Pagamento
    (codigo_pagamento, codigo_matricula, valor, data_vencimento,
     data_pagamento, situacao, forma_pagamento)
VALUES
    (1, 1, 79.90, '2026-11-10', '2026-11-01', 'Pago', 'Pix'),
    (2, 2, 149.90, '2026-11-10', '2026-11-01', 'Pago', 'Cartao'),
    (3, 3, 74.90, '2026-11-10', '2026-11-02', 'Pago', 'Dinheiro'),
    (4, 4, 119.90, '2026-11-10', NULL, 'Pendente', 'Pix'),
    (5, 5, 89.90, '2026-11-10', '2026-11-04', 'Pago', 'Transferencia');

-- Cenario 8: Controle de frequencia dos alunos.
-- Durante as primeiras semanas, a recepcao registra a entrada e a saida
-- dos alunos, relacionando cada visita ao treino previsto.
INSERT IGNORE INTO Presenca
    (codigo_presenca, codigo_matricula, codigo_treino,
     data_hora_entrada, data_hora_saida, observacao)
VALUES
    (1, 1, 1, '2026-11-10 08:00:00', '2026-11-10 09:05:00', 'Primeira sessao acompanhada'),
    (2, 2, 2, '2026-11-10 09:15:00', '2026-11-10 10:00:00', 'Aula funcional concluida'),
    (3, 3, 3, '2026-11-11 17:30:00', '2026-11-11 18:35:00', 'Treino de resistencia'),
    (4, 4, 4, '2026-11-12 14:00:00', '2026-11-12 14:40:00', 'Sessao de mobilidade'),
    (5, 5, 5, '2026-11-13 18:00:00', '2026-11-13 19:10:00', 'Treino geral acompanhado');

-- =====================================================
-- 4. ATUALIZACAO DE 8 REGISTROS INVESTIGADOS NO DQL
-- =====================================================

-- Atualizando os emails dos tres primeiros alunos.

UPDATE Aluno
SET email = 'joao.silva@academia.example'
WHERE codigo_aluno = 1;

UPDATE Aluno
SET email = 'maria.santos@academia.example'
WHERE codigo_aluno = 2;

UPDATE Aluno
SET email = 'lucas.costa@academia.example'
WHERE codigo_aluno = 3;


-- Atualizando as observacoes das tres primeiras matriculas.

UPDATE Matricula
SET observacao = 'Acompanhamento mensal solicitado'
WHERE codigo_matricula = 1;

UPDATE Matricula
SET observacao = 'Matricula com acompanhamento regular'
WHERE codigo_matricula = 2;

UPDATE Matricula
SET observacao = 'Aluno participa das atividades normalmente'
WHERE codigo_matricula = 3;


-- Atualizando os objetivos dos dois primeiros treinos.

UPDATE Treino
SET objetivo = 'Aprimorar resistencia e condicionamento fisico'
WHERE codigo_treino = 1;

UPDATE Treino
SET objetivo = 'Desenvolver forca e resistencia muscular'
WHERE codigo_treino = 2;

-- =====================================================
-- 5. INSERCAO DE REGISTROS DE TESTE PARA EXCLUSAO
-- =====================================================

INSERT INTO Presenca
    (codigo_matricula, codigo_treino,
     data_hora_entrada, data_hora_saida, observacao)
VALUES
    (1, 1, '2026-11-14 08:00:00', '2026-11-14 09:00:00', 'registro de teste 1'),
    (2, 2, '2026-11-14 09:00:00', '2026-11-14 10:00:00', 'registro de teste 2'),
    (3, 3, '2026-11-14 10:00:00', '2026-11-14 11:00:00', 'registro de teste 3');

-- Excluindo os tres registros de teste investigados.
DELETE FROM Presenca
WHERE codigo_presenca IN (6, 7, 8);