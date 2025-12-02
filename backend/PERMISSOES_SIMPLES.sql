-- Script SIMPLES para dar permissões ao usuário APIenem
-- Execute este script no pgAdmin conectado ao banco APIenem como superusuário

-- Dar permissões em todas as tabelas
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO APIenem;

-- Dar permissões nas sequências (para IDs automáticos)
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO APIenem;

-- Dar permissões para tabelas futuras também
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT ALL ON TABLES TO APIenem;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT ALL ON SEQUENCES TO APIenem;

