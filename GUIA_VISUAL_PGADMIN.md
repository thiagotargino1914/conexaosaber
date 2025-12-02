# 🖼️ Guia Visual: Resolver Permissões no pgAdmin

## 📍 Passo 1: Ver Qual Usuário Está Conectado

### No pgAdmin:

1. **Olhe no painel esquerdo:**
   ```
   Servers
     └─ PostgreSQL X (algum número)
         └─ Databases
             └─ APIenem
   ```

2. **Clique com botão direito em "PostgreSQL X"** (ou o nome do seu servidor)

3. **Se aparecer opção "Disconnect Server"** = Você está conectado ✅

4. **Veja as propriedades do servidor:**
   - Clique com botão direito no servidor
   - Selecione "Properties"
   - Na aba "Connection" você verá o usuário

---

## 🔧 Passo 2: Verificar Qual Usuário Criou as Tabelas

### Execute no Query Tool do banco APIenem:

1. **Clique com botão direito no banco `APIenem`**
2. **Selecione "Query Tool"**
3. **Cole e execute este SQL:**

```sql
SELECT DISTINCT tableowner FROM pg_tables WHERE schemaname = 'public';
```

4. **Anote qual usuário apareceu** (provavelmente será `postgres`)

---

## ✅ Passo 3: Solução Mais Simples

**Opção A:** Usar o mesmo usuário que criou as tabelas

Se o resultado foi `postgres`, vamos usar esse usuário no `.env`:

```
DATABASE_URL="postgresql://postgres:SUA_SENHA@localhost:5432/APIenem?schema=public"
```

**Opção B:** Resetar senha do postgres ou criar novo usuário

---

## 🔑 Como Descobrir/Resetar Senha do PostgreSQL

### Método 1: Resetar Senha via Arquivo

1. **Pare o serviço PostgreSQL:**
   - Abra "Gerenciador de Serviços" (Win + R, digite `services.msc`)
   - Procure por "postgresql"
   - Clique com botão direito → "Parar"

2. **Edite o arquivo `pg_hba.conf`:**
   - Localização típica: `C:\Program Files\PostgreSQL\[versão]\data\pg_hba.conf`
   - Ou: `C:\db\postgres\APIenem\data\pg_hba.conf`
   - Encontre a linha:
     ```
     host    all             all             127.0.0.1/32            scram-sha-256
     ```
   - Substitua `scram-sha-256` por `trust`
   - Salve o arquivo

3. **Inicie o serviço PostgreSQL novamente**

4. **Conecte sem senha e altere:**
   ```sql
   ALTER USER postgres WITH PASSWORD 'nova_senha_aqui';
   ```

5. **Volte o arquivo `pg_hba.conf` ao original** (`scram-sha-256`)

### Método 2: Usar o Windows Authentication

Alguns PostgreSQL permitem autenticação Windows.

---

## 🎯 Solução Rápida: Usar Postgres com Senha Vazia

Se você configurou o PostgreSQL com senha vazia, tente no `.env`:

```
DATABASE_URL="postgresql://postgres:@localhost:5432/APIenem?schema=public"
```

Ou se a senha for `postgres`:

```
DATABASE_URL="postgresql://postgres:postgres@localhost:5432/APIenem?schema=public"
```

---

## 💡 Alternativa: Criar Novo Usuário com Permissões

Se você conseguir acessar o banco de alguma forma, execute:

```sql
-- Criar novo usuário
CREATE USER redamax_user WITH PASSWORD 'senha123';

-- Dar permissões
GRANT ALL PRIVILEGES ON DATABASE APIenem TO redamax_user;

-- No banco APIenem:
\c APIenem
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO redamax_user;
```

Depois atualize o `.env`:
```
DATABASE_URL="postgresql://redamax_user:senha123@localhost:5432/APIenem?schema=public"
```

---

**Me avise qual método você quer tentar primeiro!** 😊

