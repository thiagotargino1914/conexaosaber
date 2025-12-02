-- ============================================================
-- SOLUÇÃO DEFINITIVA: Verificar e Configurar Usuário
-- Execute este script passo a passo no Query Tool
-- ============================================================

-- PASSO 1: Ver qual usuário está conectado AGORA
SELECT current_user AS "Usuário Conectado Agora";

-- PASSO 2: Ver TODOS os usuários que existem
SELECT 
    rolname AS "Usuário",
    rolsuper AS "É Superuser"
FROM pg_roles
WHERE rolcanlogin = true
ORDER BY rolname;

-- PASSO 3: Ver qual usuário criou as tabelas
SELECT DISTINCT 
    tableowner AS "Proprietário das Tabelas"
FROM pg_tables
WHERE schemaname = 'public';

-- ============================================================
-- Se você quer CRIAR o usuário APIenem:
-- ============================================================

-- Opção A: Criar sem aspas (será convertido para minúsculas: apienem)
CREATE USER apienem WITH PASSWORD '99' SUPERUSER;

-- Opção B: Criar com aspas (mantém maiúsculas: APIenem)
-- Descomente a linha abaixo se quiser:
-- CREATE USER "APIenem" WITH PASSWORD '99' SUPERUSER;

-- ============================================================
-- DEPOIS de criar, dar permissões:
-- ============================================================

-- Se criou sem aspas (minúsculas):
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO apienem;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO apienem;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT ALL ON TABLES TO apienem;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT ALL ON SEQUENCES TO apienem;

-- Se criou com aspas (maiúsculas), use:
-- GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO "APIenem";
-- GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO "APIenem";
-- ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT ALL ON TABLES TO "APIenem";
-- ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT ALL ON SEQUENCES TO "APIenem";

