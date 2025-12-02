-- ============================================================
-- DAR PERMISSÕES PARA O USUÁRIO APIenem (com maiúsculas)
-- Execute este script no Query Tool do banco APIenem
-- ============================================================

-- Dar permissões em todas as tabelas existentes
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO APIenem;

-- Dar permissões nas sequências (para IDs automáticos)
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO APIenem;

-- Dar permissões para tabelas futuras também
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT ALL ON TABLES TO APIenem;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT ALL ON SEQUENCES TO APIenem;

-- Dar permissão na schema
GRANT ALL ON SCHEMA public TO APIenem;

-- Verificar se as permissões foram aplicadas
SELECT 
    table_name AS "Tabela",
    grantee AS "Usuário",
    privilege_type AS "Permissão"
FROM information_schema.table_privileges
WHERE grantee = 'APIenem'
ORDER BY table_name, privilege_type;

