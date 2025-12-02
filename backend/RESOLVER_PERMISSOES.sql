-- ============================================================
-- SCRIPT PARA CRIAR USUÁRIO E DAR PERMISSÕES
-- Execute este script conectado como postgres (superusuário)
-- ============================================================

-- Passo 1: Criar o usuário APIenem (se não existir)
CREATE USER APIenem WITH PASSWORD '99';

-- Passo 2: Dar permissão para conectar ao banco
GRANT CONNECT ON DATABASE APIenem TO APIenem;

-- Passo 3: Conectar ao banco APIenem (execute manualmente ou use \c APIenem)
-- \c APIenem

-- Passo 4: Dar permissões na schema (execute no banco APIenem)
GRANT ALL ON SCHEMA public TO APIenem;

-- Passo 5: Dar permissões em todas as tabelas
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO APIenem;

-- Passo 6: Dar permissões nas sequências
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO APIenem;

-- Passo 7: Dar permissões para tabelas futuras
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT ALL ON TABLES TO APIenem;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT ALL ON SEQUENCES TO APIenem;

