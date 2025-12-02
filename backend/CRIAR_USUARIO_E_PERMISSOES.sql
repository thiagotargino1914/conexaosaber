-- ============================================================
-- Script para Criar Usuário e Dar Permissões
-- Execute este script conectado como postgres (superusuário)
-- ============================================================

-- 1. Criar o usuário APIenem (se não existir)
DO $$
BEGIN
    IF NOT EXISTS (SELECT FROM pg_catalog.pg_roles WHERE rolname = 'APIenem') THEN
        CREATE USER APIenem WITH PASSWORD '99';
        RAISE NOTICE 'Usuário APIenem criado com sucesso';
    ELSE
        RAISE NOTICE 'Usuário APIenem já existe';
    END IF;
END
$$;

-- 2. Garantir que o usuário pode conectar ao banco
GRANT CONNECT ON DATABASE APIenem TO APIenem;

-- 3. Conectar ao banco APIenem e dar permissões
\c APIenem

-- 4. Dar permissões na schema public
GRANT ALL ON SCHEMA public TO APIenem;
GRANT CREATE ON SCHEMA public TO APIenem;

-- 5. Dar permissões em todas as tabelas existentes
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO APIenem;

-- 6. Dar permissões nas sequências (para IDs automáticos)
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO APIenem;

-- 7. Dar permissões para tabelas futuras também
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT ALL ON TABLES TO APIenem;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT ALL ON SEQUENCES TO APIenem;

-- 8. Dar permissões específicas em cada tabela
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE users TO APIenem;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE email_verifications TO APIenem;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE refresh_tokens TO APIenem;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE themes TO APIenem;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE essays TO APIenem;

-- 9. Verificar permissões (opcional - para confirmar)
SELECT 
    table_name,
    grantee,
    privilege_type
FROM information_schema.table_privileges
WHERE table_schema = 'public'
ORDER BY table_name, grantee;

