-- Script para dar permissões ao usuário APIenem em todas as tabelas
-- Execute este script no pgAdmin conectado como usuário postgres ou superusuário

-- Dar permissões ao usuário APIenem no banco de dados
GRANT ALL PRIVILEGES ON DATABASE APIenem TO APIenem;

-- Conectar ao banco APIenem e dar permissões nas tabelas
\c APIenem

-- Dar permissões em todas as tabelas
GRANT ALL PRIVILEGES ON TABLE users TO APIenem;
GRANT ALL PRIVILEGES ON TABLE email_verifications TO APIenem;
GRANT ALL PRIVILEGES ON TABLE refresh_tokens TO APIenem;
GRANT ALL PRIVILEGES ON TABLE themes TO APIenem;
GRANT ALL PRIVILEGES ON TABLE essays TO APIenem;

-- Dar permissões na schema public
GRANT ALL ON SCHEMA public TO APIenem;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO APIenem;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO APIenem;

-- Dar permissões para tabelas futuras também
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT ALL ON TABLES TO APIenem;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT ALL ON SEQUENCES TO APIenem;

-- Verificar permissões (opcional)
SELECT 
    table_name,
    privilege_type
FROM information_schema.table_privileges
WHERE grantee = 'APIenem'
ORDER BY table_name;

