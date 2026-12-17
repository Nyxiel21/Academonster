-- DQL: consultas para investigar e apresentar os dados.
-- Execute as investigacoes apos os INSERTs iniciais do DML.
-- Execute as verificacoes apos os UPDATEs do DML.
-- Execute a investigacao dos registros de teste apos seu INSERT no DML.
-- Execute os relatorios finais apos o DELETE no DML.
USE Academia;

-- Pergunta: quantos registros existem em cada tabela?

SELECT 'Aluno' AS tabela, COUNT(*) AS quantidade FROM Aluno
UNION ALL   
SELECT 'Professor', COUNT(*) FROM Professor
UNION ALL
SELECT 'Plano', COUNT(*) FROM Plano
UNION ALL
SELECT 'Matricula', COUNT(*) FROM Matricula
UNION ALL
SELECT 'Treino', COUNT(*) FROM Treino
UNION ALL
SELECT 'Pagamento', COUNT(*) FROM Pagamento
UNION ALL
SELECT 'AvaliacaoFisica', COUNT(*) FROM AvaliacaoFisica
UNION ALL
SELECT 'Presenca', COUNT(*) FROM Presenca;

-- Pergunta: quais sao os dados de contato dos tres primeiros alunos?
SELECT codigo_aluno, nome_completo, telefone, email
FROM Aluno
WHERE codigo_aluno IN (1, 2, 3);
/*
Resultado encontrado:
1 - Joao Pedro Silva - email: NULL
2 - Maria Eduarda Santos - email: NULL
3 - Lucas Gabriel Costa - email: NULL
*/

-- Pergunta: quais sao as observacoes das tres primeiras matriculas?
SELECT codigo_matricula, codigo_aluno, status, observacao
FROM Matricula
WHERE codigo_matricula IN (1, 2, 3);
/*
Resultado encontrado:
1 - Aluno 1 - Ativa - Sem obs
2 - Aluno 2 - Ativa - Sem obs
3 - Aluno 3 - Ativa - Sem obs
*/

-- Pergunta: quais sao os objetivos dos dois primeiros treinos?
SELECT codigo_treino, nome_treino, objetivo
FROM Treino
WHERE codigo_treino IN (1, 2);
/*
Resultado encontrado:
1 - Treino A: Adaptacao - Desenvolver resistencia e aprender a execucao correta
2 - Circuito funcional - Melhorar o condicionamento geral
*/

-- Conferindo os emails dos alunos.
SELECT codigo_aluno, nome_completo, email
FROM Aluno
WHERE codigo_aluno IN (1, 2, 3);

-- Conferindo as observacoes das matriculas.
SELECT codigo_matricula, codigo_aluno, observacao
FROM Matricula
WHERE codigo_matricula IN (1, 2, 3);

-- Conferindo os objetivos dos treinos.
SELECT codigo_treino, nome_treino, objetivo
FROM Treino
WHERE codigo_treino IN (1, 2);
/*
Resultado da verificacao:
Aluno:
1 - Joao Pedro Silva - joao.silva@academia.example
2 - Maria Eduarda Santos - maria.santos@academia.example
3 - Lucas Gabriel Costa - lucas.costa@academia.example

Matricula:
1 - Acompanhamento mensal solicitado
2 - Matricula com acompanhamento regular
3 - Aluno participa das atividades normalmente

Treino:
1 - Aprimorar resistencia e condicionamento fisico
2 - Desenvolver forca e resistencia muscular
*/

-- Pergunta: quais matriculas estao canceladas?
SELECT *
FROM Matricula
WHERE status = 'Cancelada';

-- Pergunta: quais pagamentos estao cancelados?
SELECT *
FROM Pagamento
WHERE situacao = 'Cancelado';

-- Pergunta: quais pagamentos estao pendentes ou atrasados?
SELECT *
FROM Pagamento
WHERE situacao IN ('Pendente', 'Atrasado');
/*
Resultado encontrado:
1 registro:
Pagamento 4 - Matricula 4 - R$ 119,90 - Pendente.
*/

-- Pergunta: quais registros existem nas tabelas de treino e presenca?
SELECT * FROM Treino;

SELECT * FROM Presenca;

-- Conferindo os tres registros de teste que serao excluidos.
SELECT codigo_presenca, codigo_matricula,
       codigo_treino, observacao
FROM Presenca
WHERE codigo_presenca IN (6, 7, 8);

-- Verifica se alguma tabela possui chave estrangeira apontando para Presenca.

SELECT TABLE_NAME, COLUMN_NAME, CONSTRAINT_NAME
FROM INFORMATION_SCHEMA.KEY_COLUMN_USAGE
WHERE REFERENCED_TABLE_SCHEMA = DATABASE()
AND REFERENCED_TABLE_NAME = 'Presenca';

/*
Resultado da investigacao:
Foram identificados tres registros de teste:
codigos 6, 7 e 8.

A consulta de dependencias nao retornou resultados.
Nenhuma tabela possui chave estrangeira apontando
para Presenca.

Ordem de exclusao:
1. Presenca.
*/

-- Pergunta de negocio:
-- Quais alunos possuem matriculas e quais planos contrataram?
SELECT
    Aluno.nome_completo,
    Matricula.codigo_matricula,
    Plano.nome_plano,
    Matricula.status
FROM Aluno
INNER JOIN Matricula
    ON Aluno.codigo_aluno = Matricula.codigo_aluno
INNER JOIN Plano
    ON Matricula.codigo_plano = Plano.codigo_plano
ORDER BY
    Aluno.nome_completo ASC,
    Matricula.codigo_matricula DESC;
/*
Resultado da consulta:
Beatriz Almeida Rocha | 4 | Funcional | Ativa
Joao Pedro Silva | 1 | Trimestral | Ativa
Lucas Gabriel Costa | 3 | Semestral | Ativa
Maria Eduarda Santos | 2 | Completo | Ativa
Pedro Henrique Melo | 5 | Essencial | Ativa

Foram encontrados 5 alunos com matriculas ativas,
cada um associado ao seu respectivo plano.
*/

-- Pergunta: quais alunos possuem matricula,
-- mas ainda nao possuem pagamento registrado?

SELECT
    Aluno.nome_completo,
    Matricula.codigo_matricula,
    Pagamento.codigo_pagamento
FROM Aluno
LEFT JOIN Matricula
    ON Aluno.codigo_aluno = Matricula.codigo_aluno
LEFT JOIN Pagamento
    ON Matricula.codigo_matricula = Pagamento.codigo_matricula
WHERE Pagamento.codigo_pagamento IS NULL;
/*
Resultado da consulta:
Nenhum registro foi retornado.

Conclusao:
Todos os alunos matriculados possuem pagamentos
registrados no sistema. Nao foram encontrados
alunos sem associacao com pagamentos.
*/

-- Pergunta: qual a quantidade de pagamentos e o valor
-- total registrado para cada plano?

SELECT
    Plano.nome_plano,
    COUNT(Pagamento.codigo_pagamento) AS quantidade_pagamentos,
    SUM(Pagamento.valor) AS valor_total_registrado
FROM Plano
INNER JOIN Matricula
    ON Plano.codigo_plano = Matricula.codigo_plano
INNER JOIN Pagamento
    ON Matricula.codigo_matricula = Pagamento.codigo_matricula
GROUP BY Plano.nome_plano
ORDER BY valor_total_registrado DESC;
/*
Resultado da consulta:
Completo    | 1 | 149.90
Funcional   | 1 | 119.90
Essencial   | 1 | 89.90
Trimestral  | 1 | 79.90
Semestral   | 1 | 74.90

Conclusao:
Foram encontrados 5 planos, cada um com 1 pagamento
registrado. O plano Completo apresentou o maior
valor registrado, enquanto o Semestral apresentou
o menor valor.
*/