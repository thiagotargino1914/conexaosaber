# 🔧 Como Corrigir a Conexão com PostgreSQL

## ❌ Problema

O erro indica que as **credenciais do PostgreSQL** no arquivo `.env` estão incorretas.

```
Authentication failed against database server at `localhost`, 
the provided database credentials for `postgres` are not valid.
```

---

## ✅ Solução: Configurar DATABASE_URL Correta

### Passo 1: Descobrir suas credenciais do PostgreSQL

Você precisa saber:
- **Usuário:** Geralmente `postgres` (ou outro que você criou)
- **Senha:** A senha que você definiu ao instalar o PostgreSQL
- **Porta:** Geralmente `5432` (padrão)
- **Nome do banco:** `redamax_db` (você já criou)

### Passo 2: Editar o arquivo `.env`

1. Vá para: `Redmax-main/Redmax-main/backend/.env`

2. Encontre a linha:
   ```env
   DATABASE_URL="postgresql://postgres:postgres@localhost:5432/redamax_db?schema=public"
   ```

3. **Substitua pelos seus dados:**
   ```env
   DATABASE_URL="postgresql://USUARIO:SENHA@localhost:5432/redamax_db?schema=public"
   ```

   **Exemplo:**
   - Se seu usuário é `postgres` e senha é `minhasenha123`:
     ```env
     DATABASE_URL="postgresql://postgres:minhasenha123@localhost:5432/redamax_db?schema=public"
     ```

### Passo 3: Formato da DATABASE_URL

```
postgresql://USUARIO:SENHA@HOST:PORTA/NOME_DO_BANCO?schema=public
```

**Componentes:**
- `USUARIO`: Seu usuário do PostgreSQL (geralmente `postgres`)
- `SENHA`: Sua senha do PostgreSQL
- `HOST`: Geralmente `localhost`
- `PORTA`: Geralmente `5432`
- `NOME_DO_BANCO`: `redamax_db` (você já criou)

---

## 🔍 Como Descobrir suas Credenciais

### Opção 1: Se você lembra da senha
- Use a senha que você definiu ao instalar o PostgreSQL

### Opção 2: Se não lembra da senha
1. Abra o **pgAdmin** (se instalou)
2. Ou tente resetar a senha do PostgreSQL
3. Ou crie um novo usuário com senha conhecida

### Opção 3: Testar conexão manualmente

Abra o CMD e teste:

```bash
psql -U postgres -d redamax_db
```

Se pedir senha e você conseguir entrar, use essa senha no `.env`.

---

## 📝 Exemplo Completo do .env

```env
# Database
DATABASE_URL="postgresql://postgres:SUA_SENHA_AQUI@localhost:5432/redamax_db?schema=public"
```

**⚠️ IMPORTANTE:**
- Substitua `SUA_SENHA_AQUI` pela senha real do PostgreSQL
- Mantenha as aspas duplas `"..."` ao redor da URL
- Não deixe espaços antes ou depois do `=`

---

## ✅ Após Configurar

1. **Salve o arquivo `.env`**

2. **Reinicie o servidor:**
   - Pare o servidor (Ctrl+C)
   - Execute novamente: `npm run dev`

3. **Você deve ver:**
   ```
   ✅ Connected to database
   ```

---

## 🆘 Se Ainda Não Funcionar

### Verificar se PostgreSQL está rodando:

```bash
# Windows - verificar serviço
sc query postgresql-x64-XX
```

Ou verifique no **Gerenciador de Serviços do Windows**:
- Pressione `Win + R`
- Digite: `services.msc`
- Procure por "PostgreSQL"
- Verifique se está "Em execução"

### Verificar porta:

A porta padrão é `5432`. Se você mudou, atualize no `.env`.

### Criar novo usuário (se necessário):

```sql
-- Conecte como superusuário
CREATE USER redamax_user WITH PASSWORD 'senha_segura_123';
GRANT ALL PRIVILEGES ON DATABASE redamax_db TO redamax_user;
```

Depois use no `.env`:
```env
DATABASE_URL="postgresql://redamax_user:senha_segura_123@localhost:5432/redamax_db?schema=public"
```

---

## 📞 Precisa de Ajuda?

Se você me informar:
- Seu usuário do PostgreSQL
- Sua senha do PostgreSQL

Eu posso criar o arquivo `.env` correto para você!

Ou se preferir, você pode editar manualmente seguindo os passos acima.


