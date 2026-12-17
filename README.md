# Academonster
### Sistema de gerenciamento de academia

## 📌 Sobre o projeto

O **Academonster** é um projeto de banco de dados desenvolvido para representar o funcionamento de uma academia, permitindo organizar e gerenciar informações relacionadas a alunos, professores, planos, matrículas, treinos, pagamentos, avaliações físicas e registros de presença.

O projeto foi desenvolvido como atividade acadêmica da disciplina de **Programação e Banco de Dados**, com o objetivo de aplicar conceitos de modelagem, criação, manipulação e consulta de bancos de dados relacionais.

## 🎯 Objetivos

- Organizar os cadastros de alunos e professores.
- Gerenciar planos e matrículas.
- Registrar treinos e avaliações físicas.
- Controlar pagamentos e situações financeiras.
- Acompanhar a frequência dos alunos.
- Aplicar relacionamentos entre tabelas por meio de chaves primárias e estrangeiras.
- Desenvolver consultas para análise e apresentação de informações.

## 🛠️ Tecnologias utilizadas

- **MySQL:** sistema de gerenciamento de banco de dados relacional.
- **MySQL Workbench:** ferramenta utilizada para criação, execução e gerenciamento dos scripts SQL.
- **SQL:** linguagem utilizada para definir a estrutura, manipular os dados e realizar consultas.

## 🗄️ Estrutura do banco de dados

O banco de dados `Academia` é composto por oito tabelas:

| Tabela | Finalidade |
|---|---|
| Aluno | Armazena os dados dos alunos. |
| Professor | Armazena os dados dos profissionais da academia. |
| Plano | Registra os planos oferecidos. |
| Matricula | Controla as matrículas dos alunos. |
| Treino | Armazena os treinos elaborados pelos professores. |
| Pagamento | Registra os pagamentos e suas situações. |
| AvaliacaoFisica | Armazena as avaliações físicas dos alunos. |
| Presenca | Registra a frequência dos alunos. |

As tabelas possuem relacionamentos estabelecidos por chaves primárias (PK) e chaves estrangeiras (FK), garantindo a integridade dos dados.

## Modelos

### 1. Modelo de Entidade e Relacionamento
<img width="1620" height="971" alt="Diagrama ER" src="https://github.com/user-attachments/assets/fffcbfad-a7a5-4148-8662-44b3c0508c7b" />


### 2. Modelo Relacional

## 📂 Organização dos arquivos

O projeto possui três scripts SQL, separados conforme suas responsabilidades:

### 1. `script-ddl.sql`

Responsável pela definição e evolução da estrutura do banco de dados.

Principais comandos:
- `CREATE DATABASE`
- `CREATE TABLE`
- `ALTER TABLE`

Inclui a criação das tabelas, definição de chaves, restrições e alterações na estrutura.

### 2. `script-dml.sql`

Responsável pela manipulação dos registros armazenados no banco.

Principais comandos:
- `INSERT`
- `UPDATE`
- `DELETE`

Contém o povoamento inicial, as atualizações de registros investigados e a inserção e exclusão controlada de registros de teste.

### 3. `script-dql.sql`

Responsável pelas consultas e análises dos dados.

Principais recursos utilizados:
- `SELECT`
- `INNER JOIN`
- `LEFT JOIN`
- `GROUP BY`
- `ORDER BY`
- `COUNT()`
- `SUM()`

Apresenta consultas de investigação, verificações e relatórios relacionados ao funcionamento da academia.

## ▶️ Como executar o projeto

A execução deve respeitar a dependência entre os scripts e as etapas de manipulação dos dados.

1. Abra o MySQL Workbench e conecte-se ao servidor MySQL.
2. Execute o `script-ddl.sql` para criar o banco e suas tabelas.
3. Execute os comandos de povoamento inicial do `script-dml.sql`.
4. Execute as consultas iniciais de investigação do `script-dql.sql`.
5. Execute os comandos `UPDATE` do `script-dml.sql`.
6. Execute as consultas de verificação dos dados atualizados no `script-dql.sql`.
7. Execute o `INSERT` dos registros de teste no `script-dml.sql`.
8. Execute as consultas de investigação e dependências dos registros de teste no `script-dql.sql`.
9. Execute o `DELETE` dos registros de teste no `script-dml.sql`.
10. Execute os relatórios finais do `script-dql.sql`.

**Atenção:** os comandos devem ser executados por etapas, selecionando os respectivos blocos no MySQL Workbench. O DDL contém alterações de estrutura que não devem ser reaplicadas indiscriminadamente em um banco já configurado.

## 📊 Relatórios e consultas

O projeto apresenta três consultas principais:

- **Relatório de matrículas:** relaciona alunos, matrículas e planos contratados.
- **Relatório de pagamentos ausentes:** identifica matrículas sem registros de pagamento.
- **Relatório financeiro por plano:** apresenta a quantidade de pagamentos e o valor total registrado para cada plano.

Também são realizadas investigações específicas antes das atualizações e exclusões, permitindo documentar os registros utilizados nas operações.

## 📚 Finalidade acadêmica

Este projeto tem como finalidade demonstrar, na prática, a aplicação dos conceitos de banco de dados relacionais, incluindo:

- Criação e evolução de estruturas.
- Definição de relacionamentos e restrições.
- Inserção, atualização e exclusão de registros.
- Consultas envolvendo múltiplas tabelas.
- Utilização de funções de agregação.
- Organização e separação de responsabilidades entre DDL, DML e DQL.

---

**Academonster**  
*Projeto acadêmico de banco de dados para gerenciamento de academia.*
