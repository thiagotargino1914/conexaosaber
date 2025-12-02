-- ============================================================
-- DAR PERMISSÕES USANDO ASPAS (para manter maiúsculas)
-- Execute este script no Query Tool do banco APIenem
-- ============================================================

-- IMPORTANTE: Usar ASPAS DUPLAS para manter o case exato
-- Sem aspas, PostgreSQL converte para minúsculas (apienem)
-- Com aspas, mantém exatamente como está (APIenem)

-- Dar permissões em todas as tabelas (COM ASPAS)
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO "APIenem";

-- Dar permissões nas sequências (COM ASPAS)
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO "APIenem";

-- Dar permissões para tabelas futuras (COM ASPAS)
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT ALL ON TABLES TO "APIenem";
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT ALL ON SEQUENCES TO "APIenem";

-- Dar permissão na schema (COM ASPAS)
GRANT ALL ON SCHEMA public TO "APIenem";

-- Verificar se funcionou
SELECT 
    table_name AS "Tabela",
    grantee AS "Usuário",
    privilege_type AS "Permissão"
FROM information_schema.table_privileges
WHERE grantee IN ('APIenem', 'apienem')
ORDER BY table_name, privilege_type;

