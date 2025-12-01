# Gerenciador de Tarefas - Scripts SQL

Repositório com scripts SQL para a atividade prática: criação e manipulação de dados no mini-mundo "Gerenciador de Tarefas".

## Conteúdo
- `01_create_tables.sql` — DDL para criar banco e tabelas (`status`, `usuario`, `tarefas`).
- `02_inserts.sql` — INSERTs de exemplo para popular as tabelas.
- `03_queries_updates_deletes.sql` — Consultas (SELECT), UPDATEs e DELETEs de exemplo (requisito da atividade).

## Como executar
1. Abra MySQL Workbench ou outra ferramenta compatível.
2. Execute `01_create_tables.sql` para criar o banco e as tabelas.
3. Execute `02_inserts.sql` para popular a base com dados de exemplo.
4. Execute `03_queries_updates_deletes.sql` para testar consultas e operações DML.
5. Adapte os scripts conforme necessário.

## Observações
- As constraints de FK usam `ON DELETE NO ACTION` por padrão.
- Verifique IDs antes de executar UPDATE/DELETE em ambiente real.
- Para rodar em ambiente local, ajuste credenciais de conexão conforme necessário.

## Licença
Atividade acadêmica — uso pessoal/avaliação.
