# 🔧 Passo a Passo: Resolver Problema do Usuário

## ❌ O Problema

O PostgreSQL diz que a role "apienem" não existe. Isso pode ser porque:
- O usuário não foi criado ainda
- O nome está diferente (maiúsculas/minúsculas)

---

## ✅ Solução em 3 Passos

### PASSO 1: Descobrir Qual Usuário Você Está Usando

No Query Tool do banco `APIenem`, execute:

```sql
SELECT current_user AS "Usuário Conectado";
```

**Anote qual usuário apareceu!** (pode ser `postgres` ou outro)

---

### PASSO 2: Criar o Usuário APIenem

No Query Tool, execute:

```sql
-- Criar usuário (sem aspas = minúsculas)
CREATE USER apienem WITH PASSWORD '99' SUPERUSER;
```

**OU** se quiser manter maiúsculas:

```sql
-- Criar com aspas (mantém maiúsculas)
CREATE USER "APIenem" WITH PASSWORD '99' SUPERUSER;
```

---

### PASSO 3: Dar Permissões

**Se criou sem aspas (minúsculas), execute:**

```sql
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO apienem;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO apienem;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT ALL ON TABLES TO apienem;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT ALL ON SEQUENCES TO apienem;
```

**Se criou com aspas (maiúsculas), use:**

```sql
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO "APIenem";
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO "APIenem";
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT ALL ON TABLES TO "APIenem";
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT ALL ON SEQUENCES TO "APIenem";
```

---

## 🎯 Alternativa Mais Simples

**Se o servidor já está funcionando**, significa que você já tem um usuário válido conectando!

Nesse caso, você pode:

1. **Manter como está** - Se está funcionando, não precisa mudar nada!

2. **Ou descobrir qual usuário está sendo usado:**
   - O servidor já conectou ao banco
   - Veja no `.env` qual usuário está na `DATABASE_URL`

---

## 📝 Importante Sobre Case-Sensitive

PostgreSQL converte nomes sem aspas para **minúsculas**:

- `CREATE USER APIenem` → cria usuário `apienem` (minúsculas)
- `CREATE USER "APIenem"` → cria usuário `APIenem` (mantém maiúsculas)

Por isso, ao dar permissões, use o mesmo formato que criou!

---

**Execute o PASSO 1 primeiro e me diga qual usuário apareceu!** 
Assim eu te ajudo a criar o usuário correto! 😊

