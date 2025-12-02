# 🔧 Resolver Problema Case-Sensitive

## ❌ O Problema

O PostgreSQL converte nomes **sem aspas** para **minúsculas** automaticamente!

- Quando você escreve: `APIenem` (sem aspas)
- PostgreSQL procura: `apienem` (minúsculas)
- Mas o usuário foi criado como: `APIenem` (com maiúsculas)

---

## ✅ Solução: Usar ASPAS DUPLAS

Quando você usa **aspas duplas**, o PostgreSQL mantém o case exato!

### Script Correto (COM ASPAS):

```sql
-- Usar ASPAS DUPLAS para manter maiúsculas
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO "APIenem";
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO "APIenem";
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT ALL ON TABLES TO "APIenem";
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT ALL ON SEQUENCES TO "APIenem";
GRANT ALL ON SCHEMA public TO "APIenem";
```

---

## 🔍 Diferença Importante

| Sem Aspas | Com Aspas |
|-----------|-----------|
| `APIenem` → vira `apienem` | `"APIenem"` → mantém `APIenem` |
| ❌ Não encontra o usuário | ✅ Encontra o usuário correto |

---

## ✅ Execute Este Script

Criei o arquivo `backend/PERMISSOES_COM_ASPAS.sql` com o script correto.

**Execute no Query Tool do banco `APIenem`:**

```sql
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO "APIenem";
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO "APIenem";
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT ALL ON TABLES TO "APIenem";
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT ALL ON SEQUENCES TO "APIenem";
GRANT ALL ON SCHEMA public TO "APIenem";
```

**Importante:** Use aspas duplas `"APIenem"` em TODAS as linhas!

---

**Execute com as ASPAS e me avise se funcionou!** 😊

