USE minimundo;

-- Popular status
INSERT INTO status (descricao) VALUES
('A Fazer'),
('Em Progresso'),
('Concluído'),
('Bloqueado');

-- Popular usuarios
INSERT INTO usuario (nome) VALUES
('Ana Silva'),
('Bruno Costa'),
('Carla Souza'),
('Diego Ramos');

-- Popular tarefas (exemplos)
INSERT INTO tarefas (criado_para, id_status, criado_em, usuario_criacao, atualizado_em, usuario_alteracao, data_previsao)
VALUES
(1, 1, '2025-11-01 09:00:00', 2, NULL, NULL, '2025-11-05 17:00:00'),
(2, 2, '2025-11-02 10:15:00', 1, '2025-11-03 14:00:00', 3, '2025-11-10 12:00:00'),
(3, 3, '2025-11-05 08:30:00', 4, NULL, NULL, '2025-11-06 18:00:00'),
(1, 2, '2025-11-07 11:00:00', 1, NULL, NULL, '2025-11-12 18:00:00'),
(4, 4, '2025-11-08 16:00:00', 2, NULL, NULL, '2025-11-09 12:00:00');
