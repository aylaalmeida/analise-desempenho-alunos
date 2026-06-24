CREATE DATABASE escola;
USE escola;

CREATE TABLE alunos (
	id_aluno INT,
    nome VARCHAR(50),
    nota INT,
    frequencia INT,
    turma VARCHAR(1)
);

INSERT INTO alunos (id_aluno, nome, nota, frequencia, turma) VALUES
(1, 'Ana', 85, 90, 'A'),
(2, 'Bruno', 70, 80, 'A'),
(3, 'Carla', 95, 95, 'A'),
(4, 'Diego', 60, 70, 'A'),
(5, 'Joana', 100, 90, 'A'),
(6, 'Camylle', 97, 90, 'B'),
(7, 'Bernardo', 65, 80, 'B'),
(8, 'Emanuel', 50, 70, 'A'),
(9, 'Jonatas', 84, 85, 'B'),
(10, 'Gabriella', 98, 100, 'A'),
(11, 'Sara', 49, 60, 'B'),
(12, 'Caroline', 70, 80, 'B'),
(13, 'Pedro', 76, 90, 'B'),
(14, 'Priscila', 88, 95, 'A'),
(15, 'Breno', 95, 100, 'A'),
(16, 'Izabel', 74, 70, 'A'),
(17, 'João', 80, 75, 'B'),
(18, 'Thiago', 100, 90, 'B'),
(19, 'Ana', 73, 80, 'B'),
(20, 'Ananda', 66, 60, 'B');

SELECT * FROM alunos;

-- Média geral das notas
SELECT AVG(nota) AS media_geral
FROM alunos;

-- Média por turma
SELECT turma, AVG(nota) AS media_turma
FROM alunos
GROUP BY turma;

-- Ranking dos alunos
SELECT nome, nota
FROM alunos
ORDER BY nota DESC;

-- Top 3 alunos
SELECT nome, nota
FROM alunos
ORDER BY nota DESC
LIMIT 3;

-- Alunos com baixo desempenho
SELECT nome, nota
FROM alunos
WHERE nota < 60;

-- Taxa de aprovação
SELECT 
  COUNT(CASE WHEN nota >= 60 THEN 1 END) * 100.0 / COUNT(*) AS taxa_aprovacao
FROM alunos;

-- Rank com posição
SELECT 
  nome,
  nota,
  RANK() OVER (ORDER BY nota DESC) AS ranking
FROM alunos;