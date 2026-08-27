-- ============================================================
-- SISTEMA DE CHAMADOS - HELP DESK
-- MySQL 8.0
-- Projeto de Banco de Dados
-- ============================================================

CREATE DATABASE IF NOT EXISTS sistema_chamados;
USE sistema_chamados;

-- 1. SETOR
CREATE TABLE setor (
    id_setor INT NOT NULL AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    PRIMARY KEY (id_setor)
);

-- 2. FUNCIONARIO
CREATE TABLE funcionario (
    id_funcionario INT NOT NULL AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    email VARCHAR(100) DEFAULT NULL,
    telefone VARCHAR(20) DEFAULT NULL,
    id_setor INT DEFAULT NULL,
    PRIMARY KEY (id_funcionario),
    CONSTRAINT funcionario_ibfk_1 FOREIGN KEY (id_setor)
        REFERENCES setor (id_setor)
);

-- 3. CATEGORIA
CREATE TABLE categoria (
    id_categoria INT NOT NULL AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    descricao VARCHAR(200) DEFAULT NULL,
    PRIMARY KEY (id_categoria)
);

-- 4. PRIORIDADE
CREATE TABLE prioridade (
    id_prioridade INT NOT NULL AUTO_INCREMENT,
    nome VARCHAR(30) NOT NULL,
    PRIMARY KEY (id_prioridade)
);

-- 5. STATUS DO CHAMADO
CREATE TABLE status_chamado (
    id_status INT NOT NULL AUTO_INCREMENT,
    nome VARCHAR(30) NOT NULL,
    PRIMARY KEY (id_status)
);

-- 6. CHAMADO
CREATE TABLE chamado (
    id_chamado INT NOT NULL AUTO_INCREMENT,
    titulo VARCHAR(100) NOT NULL,
    descricao TEXT,
    data_abertura DATETIME DEFAULT CURRENT_TIMESTAMP,
    id_funcionario INT DEFAULT NULL,
    id_categoria INT DEFAULT NULL,
    id_prioridade INT DEFAULT NULL,
    id_status INT DEFAULT NULL,
    PRIMARY KEY (id_chamado),
    CONSTRAINT chamado_ibfk_1 FOREIGN KEY (id_funcionario)
        REFERENCES funcionario (id_funcionario),
    CONSTRAINT chamado_ibfk_2 FOREIGN KEY (id_categoria)
        REFERENCES categoria (id_categoria),
    CONSTRAINT chamado_ibfk_3 FOREIGN KEY (id_prioridade)
        REFERENCES prioridade (id_prioridade),
    CONSTRAINT chamado_ibfk_4 FOREIGN KEY (id_status)
        REFERENCES status_chamado (id_status)
);

-- 7. TECNICO
CREATE TABLE tecnico (
    id_tecnico INT NOT NULL AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    email VARCHAR(100) DEFAULT NULL,
    especialidade VARCHAR(100) DEFAULT NULL,
    PRIMARY KEY (id_tecnico)
);

-- 8. ATENDIMENTO
CREATE TABLE atendimento (
    id_atendimento INT NOT NULL AUTO_INCREMENT,
    data_atendimento DATETIME DEFAULT CURRENT_TIMESTAMP,
    descricao TEXT,
    solucao TEXT,
    id_chamado INT DEFAULT NULL,
    id_tecnico INT DEFAULT NULL,
    PRIMARY KEY (id_atendimento),
    CONSTRAINT atendimento_ibfk_1 FOREIGN KEY (id_chamado)
        REFERENCES chamado (id_chamado),
    CONSTRAINT atendimento_ibfk_2 FOREIGN KEY (id_tecnico)
        REFERENCES tecnico (id_tecnico)
);

-- ============================================================
-- DADOS DE DEMONSTRACAO
-- ============================================================

INSERT INTO setor (id_setor, nome) VALUES
(1, 'Recursos Humanos'),
(2, 'Financeiro'),
(3, 'Tecnologia da Informacao');

-- ============================================================
-- EXEMPLOS DE CONSULTAS
-- ============================================================

-- Listar chamados
SELECT * FROM chamado;

-- Filtrar chamados abertos
SELECT c.*
FROM chamado c
INNER JOIN status_chamado s ON s.id_status = c.id_status
WHERE s.nome = 'Aberto';

-- Funcionarios em ordem alfabetica
SELECT * FROM funcionario
ORDER BY nome ASC;

-- Quantidade de chamados por categoria
SELECT cat.nome AS categoria, COUNT(c.id_chamado) AS total_chamados
FROM categoria cat
LEFT JOIN chamado c ON c.id_categoria = cat.id_categoria
GROUP BY cat.id_categoria, cat.nome;

-- Chamados com funcionario, setor, categoria, prioridade e status
SELECT
    c.id_chamado,
    c.titulo,
    f.nome AS funcionario,
    se.nome AS setor,
    cat.nome AS categoria,
    p.nome AS prioridade,
    st.nome AS status
FROM chamado c
LEFT JOIN funcionario f ON f.id_funcionario = c.id_funcionario
LEFT JOIN setor se ON se.id_setor = f.id_setor
LEFT JOIN categoria cat ON cat.id_categoria = c.id_categoria
LEFT JOIN prioridade p ON p.id_prioridade = c.id_prioridade
LEFT JOIN status_chamado st ON st.id_status = c.id_status;

-- Historico de atendimentos e tecnico responsavel
SELECT
    c.id_chamado,
    c.titulo,
    t.nome AS tecnico,
    a.data_atendimento,
    a.descricao,
    a.solucao
FROM atendimento a
INNER JOIN chamado c ON c.id_chamado = a.id_chamado
INNER JOIN tecnico t ON t.id_tecnico = a.id_tecnico
ORDER BY a.data_atendimento DESC;
