USE company;

-- 🔹 Índices criados para otimizar JOINs e GROUP BY
-- Tipo BTREE (padrão do MySQL), ideal para buscas e agrupamentos

CREATE INDEX idx_empregado_departamento
ON empregado (id_departamento);
-- Motivo: coluna amplamente usada em JOIN e GROUP BY

CREATE INDEX idx_departamento_cidade
ON departamento (cidade);
-- Motivo: filtro frequente por cidade

-- ❓ 1. Departamento com maior número de pessoas
SELECT d.nome, COUNT(e.id_empregado) AS total_funcionarios
FROM departamento d
JOIN empregado e ON d.id_departamento = e.id_departamento
GROUP BY d.nome
ORDER BY total_funcionarios DESC
LIMIT 1;

-- ❓ 2. Departamentos por cidade
SELECT cidade, COUNT(id_departamento) AS total_departamentos
FROM departamento
GROUP BY cidade;

-- ❓ 3. Relação de empregados por departamento
SELECT d.nome AS departamento, e.nome AS empregado
FROM departamento d
JOIN empregado e ON d.id_departamento = e.id_departamento
ORDER BY d.nome;
