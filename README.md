# 🎫 Sistema de Chamados — Help Desk

Projeto de banco de dados relacional para gerenciamento de chamados de suporte técnico remoto, desenvolvido como aplicação prática de **SQL, MySQL, modelagem de dados e processos de Help Desk**.

## 📌 Sobre o projeto

O sistema foi pensado para uma operação de teleatendimento que precisa centralizar solicitações de TI, definir prioridades e manter a rastreabilidade dos atendimentos.

O banco permite relacionar cada chamado ao funcionário solicitante, setor, categoria do incidente, prioridade, status e técnico responsável, além de registrar o histórico do atendimento e a solução aplicada.

## 🛠️ Tecnologias e conceitos

- MySQL 8.0
- MySQL Workbench 8.0
- SQL
- Modelo Entidade-Relacionamento (MER)
- Modelagem lógica
- Chaves primárias (PK) e estrangeiras (FK)
- Restrições de integridade
- `SELECT`, `WHERE` e `ORDER BY`
- `GROUP BY`
- `COUNT`, `SUM`, `AVG`, `MAX` e `MIN`
- `INNER JOIN` e `LEFT JOIN`

## 🗃️ Estrutura do banco

O projeto possui **8 tabelas, 8 chaves primárias e 7 chaves estrangeiras**:

| Tabela | Finalidade |
| --- | --- |
| `setor` | Setores da organização |
| `funcionario` | Colaboradores que abrem chamados |
| `categoria` | Classificação dos incidentes |
| `prioridade` | Nível de urgência |
| `status_chamado` | Situação atual do chamado |
| `chamado` | Registro principal da solicitação |
| `tecnico` | Técnicos responsáveis pelo suporte |
| `atendimento` | Diagnóstico, procedimentos e solução |

## ⚙️ Funcionalidades modeladas

- Cadastro de setores e funcionários
- Cadastro de técnicos de TI
- Cadastro de categorias, prioridades e status
- Abertura e acompanhamento de chamados
- Registro de diagnósticos e soluções
- Histórico de atendimentos
- Consultas e relatórios para acompanhamento do suporte

## 🔎 Consultas SQL

O projeto contempla consultas com diferentes níveis de complexidade, incluindo filtros, ordenação, agrupamentos, funções de agregação e relacionamentos entre múltiplas tabelas.

Exemplos de análises possíveis:

- chamados por status;
- chamados por categoria;
- histórico de chamados por funcionário;
- identificação do setor solicitante;
- prioridade e situação de cada chamado;
- técnico responsável e solução registrada.

## 📁 Arquivo principal

O script [`sistema_chamados.sql`](sistema_chamados.sql) contém a criação do banco e das tabelas, relacionamentos, dados de demonstração e consultas SQL.

## 🎯 Objetivo

Demonstrar conhecimentos práticos em **Banco de Dados, SQL, MySQL, modelagem relacional e processos de Suporte Técnico/Help Desk**.

---

**Desenvolvido por Júlio César Carvalho Martins**  
Estudante de Análise e Desenvolvimento de Sistemas
