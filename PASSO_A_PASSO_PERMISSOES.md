# 🔐 Passo a Passo: Resolver Permissões do PostgreSQL

## ❌ Problema

O usuário `APIenem` não existe no PostgreSQL ou não tem permissões nas tabelas.

---

## ✅ Solução em 3 Passos

### PASSO 1: Conectar como postgres (superusuário)

**No pgAdmin:**

1. **Veja qual usuário está conectado:**
   - Olhe no canto superior direito
   - Se mostrar "postgres", você já está conectado como superusuário ✅
   - Se mostrar outro nome, precisa se reconectar

2. **Para reconectar como postgres:**
   - Clique com botão direito no servidor PostgreSQL
   - "Disconnect Server"
   - Depois "Connect Server"
   - **Usuário:** `postgres`
   - **Senha:** (a senha que você definiu ao instalar o PostgreSQL)
   - Clique em "OK"

---

### PASSO 2: Criar o usuário APIenem

**No Query Tool do pgAdmin (conectado como postgres):**

1. **Clique em "Query Tool"**

2. **Execute este SQL:**

```sql
-- Criar o usuário APIenem
CREATE USER APIenem WITH PASSWORD '99';
```

3. **Clique em "Execute" (F5)**

---

### PASSO 3: Dar Permissões (no banco APIenem)

1. **No pgAdmin, clique com botão direito no banco `APIenem`**
2. **Selecione "Query Tool"**
3. **Execute este SQL:**

```sql
-- Dar permissões na schema
GRANT ALL ON SCHEMA public TO APIenem;

-- Dar permissões em todas as tabelas
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO APIenem;

-- Dar permissões nas sequências
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO APIenem;

-- Dar permissões para tabelas futuras
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT ALL ON TABLES TO APIenem;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT ALL ON SEQUENCES TO APIenem;
```

4. **Clique em "Execute" (F5)**

---

## ✅ Após Executar

**Reinicie o servidor:**

1. Pare o servidor (Ctrl+C)
2. Inicie novamente:
   ```bash
   cd backend
   npm run dev
   ```

3. **Agora deve funcionar!** 🎉

---

## 🆘 Se Não Consegue Conectar como postgres

**Opção alternativa:** Use o mesmo usuário que criou as tabelas

Execute no Query Tool do banco APIenem:

```sql
-- Ver qual usuário criou as tabelas
SELECT tableowner FROM pg_tables WHERE schemaname = 'public';
```

Use esse usuário no arquivo `.env` ao invés de `APIenem`.

---

**Execute os passos acima e me avise o resultado!** 😊

