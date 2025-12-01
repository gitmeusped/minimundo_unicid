USE minimundo;

-- ==== CONSULTAS (SELECT) ====
-- 1) Listar todas as tarefas com nome do usuário responsável e status
SELECT t.id, u.nome AS responsavel, s.descricao AS status, t.criado_em, t.data_previsao
FROM tarefas t
JOIN usuario u ON t.criado_para = u.id
JOIN status s ON t.id_status = s.id
ORDER BY t.criado_em DESC
LIMIT 10;

-- 2) Tarefas atrasadas (data_previsao já passou e status != 'Concluído')
SELECT t.id, u.nome AS responsavel, s.descricao AS status, t.data_previsao
FROM tarefas t
JOIN usuario u ON t.criado_para = u.id
JOIN status s ON t.id_status = s.id
WHERE t.data_previsao < NOW() AND s.descricao <> 'Concluído'
ORDER BY t.data_previsao ASC;

-- 3) Contagem de tarefas por status
SELECT s.descricao, COUNT(*) AS total
FROM tarefas t
JOIN status s ON t.id_status = s.id
GROUP BY s.descricao
ORDER BY total DESC;

-- 4) Tarefas criadas por um determinado usuário (ex: usuario_criacao = 1)
SELECT t.id, t.criado_em, t.data_previsao, s.descricao
FROM tarefas t
JOIN status s ON t.id_status = s.id
WHERE t.usuario_criacao = 1
ORDER BY t.criado_em DESC
LIMIT 5;

-- ==== UPDATES (ao menos 3) ====
-- 1) Mudar status para 'Concluído' para a tarefa 3
UPDATE tarefas
SET id_status = (SELECT id FROM status WHERE descricao = 'Concluído' LIMIT 1), atualizado_em = NOW(), usuario_alteracao = 2
WHERE id = 3;

-- 2) Atualizar data_previsao de tarefas do usuário 1
UPDATE tarefas
SET data_previsao = DATE_ADD(data_previsao, INTERVAL 2 DAY), atualizado_em = NOW(), usuario_alteracao = 1
WHERE criado_para = 1;

-- 3) Atribuir tarefa 5 para o usuário 2
UPDATE tarefas
SET criado_para = 2, atualizado_em = NOW(), usuario_alteracao = 2
WHERE id = 5;

-- ==== DELETES (ao menos 3) ====
-- 1) Apagar tarefas de teste criadas antes de uma certa data (exemplo)
DELETE FROM tarefas WHERE criado_em < '2025-01-01';

-- 2) Apagar usuário sem tarefas vinculadas (exemplo: usuário id = 99)
DELETE FROM usuario WHERE id = 99 AND NOT EXISTS (SELECT 1 FROM tarefas t WHERE t.criado_para = usuario.id OR t.usuario_criacao = usuario.id OR t.usuario_alteracao = usuario.id);

-- 3) Apagar status inválido sem tarefas vinculadas
DELETE FROM status WHERE id = 999 AND NOT EXISTS (SELECT 1 FROM tarefas t WHERE t.id_status = status.id);
