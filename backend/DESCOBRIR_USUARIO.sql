-- ============================================================
-- SCRIPTS PARA DESCOBRIR INFORMAÇÕES DO BANCO
-- Execute no Query Tool do banco APIenem
-- ============================================================

-- 1. Ver qual usuário está conectado AGORA
SELECT current_user AS usuario_atual;

-- 2. Ver quais usuários criaram as tabelas
SELECT DISTINCT tableowner AS usuario_proprietario 
FROM pg_tables 
WHERE schemaname = 'public'
ORDER BY tableowner;

-- 3. Ver todas as tabelas e seus proprietários
SELECT 
    table_name AS tabela,
    tableowner AS proprietario
FROM pg_tables 
WHERE schemaname = 'public'
ORDER BY table_name;

-- 4. Ver todos os usuários/roles do PostgreSQL
SELECT rolname AS usuario
FROM pg_roles
WHERE rolcanlogin = true
ORDER BY rolname;

-- 5. Ver permissões nas tabelas
SELECT 
    t.table_name AS tabela,
    p.grantee AS usuario,
    p.privilege_type AS permissao
FROM information_schema.tables t
LEFT JOIN information_schema.table_privileges p 
    ON t.table_name = p.table_name
WHERE t.table_schema = 'public'
ORDER BY t.table_name, p.grantee;

