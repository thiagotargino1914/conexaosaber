# 🔍 Resolver Problema do Usuário PostgreSQL

## ❌ Problema

O PostgreSQL está dizendo que a role "apienem" não existe. Isso pode acontecer por:

1. **Case-sensitive:** PostgreSQL diferencia maiúsculas de minúsculas quando usa aspas
2. **Usuário não foi criado:** O usuário realmente não existe
3. **Nome diferente:** O usuário pode ter outro nome

---

## ✅ Solução: Verificar e Criar

### Passo 1: Verificar Qual Usuário Existe

Execute no Query Tool do banco `APIenem`:

```sql
-- Ver TODOS os usuários que existem
SELECT rolname AS usuario
FROM pg_roles
WHERE rolcanlogin = true
ORDER BY rolname;
```

**Anote qual usuário apareceu!**

---

### Passo 2: Ver Qual Usuário Está Conectado

Execute:

```sql
SELECT current_user AS usuario_atual;
```

---

### Passo 3: Criar o Usuário (Se Não Existir)

Execute este script completo:

```sql
-- Criar usuário com maiúsculas
CREATE USER APIenem WITH PASSWORD '99';

-- Ou criar com minúsculas (depende do que você precisa)
CREATE USER apienem WITH PASSWORD '99';
```

**Importante:** Se você usar aspas no nome (`"APIenem"`), o PostgreSQL mantém exatamente como está. Sem aspas, converte para minúsculas.

---

### Passo 4: Dar Permissões (Usando o Nome Correto)

Se você criou como `APIenem` (sem aspas), use **minúsculas** nas permissões:

```sql
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO apienem;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO apienem;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT ALL ON TABLES TO apienem;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT ALL ON SEQUENCES TO apienem;
```

Se você criou com aspas `"APIenem"`, use **exatamente como está**:

```sql
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO "APIenem";
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO "APIenem";
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT ALL ON TABLES TO "APIenem";
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT ALL ON SEQUENCES TO "APIenem";
```

---

## 🎯 Solução Mais Simples

### Opção A: Usar o Usuário que Já Está Conectado

Se você conseguiu executar queries antes, significa que você tem um usuário válido!

1. **Execute para descobrir qual:**
   ```sql
   SELECT current_user;
   ```

2. **Use esse usuário no arquivo `.env`:**
   ```
   DATABASE_URL="postgresql://NOME_DO_USUARIO:99@localhost:5432/APIenem?schema=public"
   ```

### Opção B: Usar Aspas Duplas para Manter Maiúsculas

Se você quer manter o nome `APIenem` com maiúsculas, use aspas:

```sql
-- Criar com aspas (mantém maiúsculas)
CREATE USER "APIenem" WITH PASSWORD '99';

-- Dar permissões com aspas
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO "APIenem";
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO "APIenem";
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT ALL ON TABLES TO "APIenem";
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT ALL ON SEQUENCES TO "APIenem";
```

E no `.env`, também use aspas na URL:
```
DATABASE_URL="postgresql://\"APIenem\":99@localhost:5432/APIenem?schema=public"
```

Ou simplesmente use minúsculas no `.env`:
```
DATABASE_URL="postgresql://apienem:99@localhost:5432/APIenem?schema=public"
```

---

## 🆘 Se Nada Funcionar

**Use o usuário que você está usando AGORA para conectar!**

Execute:

```sql
SELECT current_user;
```

E use esse nome no `.env` (pode ser `postgres` ou outro).

---

**Execute o Passo 1 e me diga qual usuário apareceu!** Assim eu te ajudo a configurar corretamente! 😊

