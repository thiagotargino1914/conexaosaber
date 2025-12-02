-- ============================================================
-- Script para Verificar e Criar Usuário
-- Execute este script no Query Tool do banco APIenem
-- ============================================================

-- 1. Ver TODOS os usuários que existem
SELECT rolname AS usuario
FROM pg_roles
WHERE rolcanlogin = true
ORDER BY rolname;

-- 2. Ver qual usuário está conectado AGORA
SELECT current_user AS usuario_atual;

-- 3. Ver qual usuário criou as tabelas
SELECT DISTINCT tableowner AS proprietario_tabelas
FROM pg_tables
WHERE schemaname = 'public';

-- 4. Criar o usuário APIenem (com letras maiúsculas/minúsculas como você quiser)
-- Se o erro continuar, tente com minúsculas:
DO $$
BEGIN
    -- Tentar criar com maiúsculas
    IF NOT EXISTS (SELECT FROM pg_catalog.pg_roles WHERE rolname = 'APIenem') THEN
        CREATE USER APIenem WITH PASSWORD '99';
        RAISE NOTICE 'Usuário APIenem criado com sucesso';
    ELSE
        RAISE NOTICE 'Usuário APIenem já existe';
    END IF;
    
    -- Tentar criar com minúsculas também
    IF NOT EXISTS (SELECT FROM pg_catalog.pg_roles WHERE rolname = 'apienem') THEN
        CREATE USER apienem WITH PASSWORD '99';
        RAISE NOTICE 'Usuário apienem criado com sucesso';
    ELSE
        RAISE NOTICE 'Usuário apienem já existe';
    END IF;
END
$$;

-- 5. Verificar novamente os usuários após criar
SELECT rolname AS usuario
FROM pg_roles
WHERE rolcanlogin = true
ORDER BY rolname;

