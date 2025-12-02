-- ============================================================
-- VERIFICAR O NOME REAL DO USUÁRIO NO POSTGRESQL
-- Execute este script para descobrir o nome exato
-- ============================================================

-- Ver todos os usuários e seus nomes EXATOS
SELECT 
    rolname AS "Nome Exato do Usuário",
    rolcanlogin AS "Pode Fazer Login",
    rolsuper AS "É Superuser"
FROM pg_roles
WHERE rolcanlogin = true
ORDER BY rolname;

-- Ver qual usuário está conectado AGORA
SELECT 
    current_user AS "Usuário Conectado",
    session_user AS "Usuário da Sessão";

-- Tentar identificar o usuário (com e sem case)
SELECT 
    CASE 
        WHEN EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 'APIenem') 
        THEN 'Usuário APIenem (maiúsculas) existe'
        ELSE 'Usuário APIenem (maiúsculas) NÃO existe'
    END AS "Status APIenem",
    CASE 
        WHEN EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 'apienem') 
        THEN 'Usuário apienem (minúsculas) existe'
        ELSE 'Usuário apienem (minúsculas) NÃO existe'
    END AS "Status apienem";

