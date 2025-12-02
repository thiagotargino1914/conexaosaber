# ⚡ Solução Rápida para Permissões

## 🎯 Vamos Descobrir Qual Usuário Você Está Usando

### Passo 1: Execute no pgAdmin

1. **No pgAdmin, clique com botão direito no banco `APIenem`**
2. **Selecione "Query Tool"**
3. **Cole e execute este SQL:**

```sql
-- Ver qual usuário criou as tabelas
SELECT DISTINCT tableowner FROM pg_tables WHERE schemaname = 'public';
```

4. **Anote qual usuário apareceu** (me diga qual foi)

---

## 🔧 Opções Baseadas no Resultado

### Se aparecer: `postgres`
**Solução:** Vamos usar o usuário `postgres` no `.env`

Você precisa da senha do postgres. Opções:
- Tentar senhas comuns: `postgres`, `admin`, `123456`, ou a senha que você costuma usar
- Ou criar um novo usuário

### Se aparecer outro usuário:
**Solução:** Usar esse usuário no `.env`

---

## 💡 Alternativa Mais Simples: Criar Novo Usuário

Se você conseguir abrir o Query Tool (mesmo que com outro usuário), execute:

```sql
-- Criar novo usuário para o projeto
CREATE USER redamax_app WITH PASSWORD 'redamax2024';

-- Dar todas as permissões no banco
GRANT ALL PRIVILEGES ON DATABASE APIenem TO redamax_app;
```

Depois, conecte ao banco APIenem e execute:

```sql
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO redamax_app;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO redamax_app;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT ALL ON TABLES TO redamax_app;
```

E atualize o `.env`:
```
DATABASE_URL="postgresql://redamax_app:redamax2024@localhost:5432/APIenem?schema=public"
```

---

## 🆘 Se Nada Funcionar

**Opção final:** Usar autenticação do Windows (se configurado):

```
DATABASE_URL="postgresql://SEU_USUARIO_WINDOWS@localhost:5432/APIenem?schema=public"
```

---

**Execute o SQL do Passo 1 e me diga qual usuário apareceu!** 
Assim eu te ajudo a configurar corretamente! 😊

