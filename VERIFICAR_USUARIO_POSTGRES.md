# 🔍 Como Conectar como Superusuário e Resolver Permissões

## ❌ Problema

O erro "role apienem não existe" significa que o usuário não existe no PostgreSQL ou está com nome diferente.

---

## ✅ Soluções

### Opção 1: Verificar qual usuário está conectado

1. **No pgAdmin**, veja qual usuário está conectado:
   - Olhe no canto superior direito do pgAdmin
   - Deve mostrar algo como "Servers > PostgreSQL X > postgres"

2. **Ou execute no Query Tool:**
   ```sql
   SELECT current_user;
   ```

### Opção 2: Conectar como postgres (superusuário)

No pgAdmin:

1. **Clique com botão direito no servidor PostgreSQL**
2. **Selecione "Connect Server"**
3. **Use as credenciais:**
   - Usuário: `postgres`
   - Senha: (a senha do superusuário)

Ou crie uma nova conexão:
- Host: `localhost`
- Port: `5432`
- Database: `postgres`
- Usuário: `postgres`
- Senha: (sua senha do postgres)

### Opção 3: Criar o usuário APIenem

Execute este script no Query Tool (conectado como postgres):

```sql
-- Criar usuário se não existir
CREATE USER APIenem WITH PASSWORD '99';

-- Dar permissões no banco
GRANT ALL PRIVILEGES ON DATABASE APIenem TO APIenem;
```

Depois, conecte ao banco APIenem e execute:

```sql
\c APIenem

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO APIenem;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO APIenem;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT ALL ON TABLES TO APIenem;
```

---

## 🔧 Script Completo

Criei o arquivo `backend/CRIAR_USUARIO_E_PERMISSOES.sql` com tudo que você precisa.

**Execute este script conectado como `postgres`** e ele vai:
1. Criar o usuário APIenem (se não existir)
2. Dar todas as permissões necessárias

---

## 📝 Passo a Passo Simples

1. **No pgAdmin, conecte como `postgres`:**
   - Clique com botão direito no servidor
   - "Connect Server"
   - Usuário: `postgres`
   - Digite a senha do postgres

2. **Abra Query Tool no banco `postgres` ou `APIenem`**

3. **Execute o script:** `backend/CRIAR_USUARIO_E_PERMISSOES.sql`

4. **Reinicie o servidor**

---

**Precisa da senha do postgres?** Se não lembrar, podemos criar um novo usuário ou resetar a senha.

