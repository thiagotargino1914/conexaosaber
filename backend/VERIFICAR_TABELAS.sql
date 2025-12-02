-- Script para verificar se as tabelas foram criadas

-- Listar todas as tabelas
SELECT table_name 
FROM information_schema.tables 
WHERE table_schema = 'public'
ORDER BY table_name;

-- Ver estrutura da tabela users
SELECT column_name, data_type, is_nullable
FROM information_schema.columns
WHERE table_name = 'users';

-- Contar registros em cada tabela
SELECT 
    'users' as tabela, COUNT(*) as total FROM users
UNION ALL
SELECT 'themes', COUNT(*) FROM themes
UNION ALL
SELECT 'essays', COUNT(*) FROM essays
UNION ALL
SELECT 'email_verifications', COUNT(*) FROM email_verifications
UNION ALL
SELECT 'refresh_tokens', COUNT(*) FROM refresh_tokens;

