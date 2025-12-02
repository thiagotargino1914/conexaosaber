# 🔐 Como Dar Permissões ao Usuário APIenem

## ❌ Problema

O erro "permissão negada para tabela themes" significa que o usuário `APIenem` não tem permissão para acessar as tabelas.

## ✅ Solução: Dar Permissões

### Opção 1: Via pgAdmin (Mais Fácil)

1. **Abra o pgAdmin**

2. **Conecte como superusuário** (geralmente `postgres`)

3. **Abra Query Tool** no banco `APIenem`

4. **Execute este script simples:**

```sql
-- Dar permissões em todas as tabelas
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO APIenem;

-- Dar permissões nas sequências (para IDs automáticos)
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO APIenem;

-- Dar permissões para tabelas futuras também
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT ALL ON TABLES TO APIenem;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT ALL ON SEQUENCES TO APIenem;
```

5. **Clique em "Execute" (F5)**

### Opção 2: Via Linha de Comando

Conecte como superusuário e execute:

```bash
psql -U postgres -d APIenem -f PERMISSOES_SIMPLES.sql
```

---

## 📋 Script Completo

Criei o arquivo `backend/PERMISSOES_SIMPLES.sql` com o script completo.

---

## ✅ Após Dar Permissões

1. **Reinicie o servidor:**
   ```bash
   # Pare (Ctrl+C) e reinicie
   npm run dev
   ```

2. **Agora deve funcionar sem erros de permissão!**

---

**Execute o script SQL e reinicie o servidor!** 🚀

