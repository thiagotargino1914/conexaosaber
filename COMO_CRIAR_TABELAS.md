# 📊 Como Criar as Tabelas no PostgreSQL

## ⚠️ Esclarecimento Importante

**Tablespace ≠ Tabelas**

- **Tablespace** (`ts_apienem`): É a organização física dos arquivos no disco - você já criou ✅
  - É apenas um espaço físico para armazenar dados
  - Localização: `C:\db\postgres\APIenem\data`
  
- **Tabelas** (`users`, `themes`, `essays`, etc): São estruturas de dados que precisam ser criadas no banco ❌
  - São as estruturas lógicas que armazenam os dados
  - Exemplos: tabela `users` (usuários), `themes` (temas), `essays` (redações)

---

## ✅ Solução: Criar as Tabelas

Criei um script SQL completo para você. Você tem **2 opções**:

### Opção 1: Executar Script SQL no pgAdmin (RECOMENDADO)

1. **Abra o pgAdmin**

2. **Conecte ao banco `APIenem`**

3. **Abra o Query Tool:**
   - Clique com botão direito no banco `APIenem`
   - Selecione "Query Tool"

4. **Execute o script:**
   - Abra o arquivo: `backend/CRIAR_TABELAS_COMPLETO.sql`
   - Copie TODO o conteúdo
   - Cole no Query Tool
   - Clique em "Execute" (ou pressione F5)

### Opção 2: Executar via Linha de Comando

No CMD ou PowerShell:

```bash
cd "C:\Users\Não Dou a Senha\Downloads\Redmax-main\Redmax-main\backend"
psql -U APIenem -d APIenem -f CRIAR_TABELAS_COMPLETO.sql
```

Digite a senha quando solicitado: `99`

---

## 📋 O que será criado

O script cria **5 tabelas**:

1. ✅ `users` - Usuários do sistema
2. ✅ `email_verifications` - Verificações de e-mail  
3. ✅ `refresh_tokens` - Tokens de autenticação
4. ✅ `themes` - Temas de redação do ENEM
5. ✅ `essays` - Redações dos usuários

E também cria todos os **índices** necessários para melhor performance.

---

## ✅ Verificar se Funcionou

Após executar o script, reinicie o servidor:

1. **Pare o servidor** (Ctrl+C)

2. **Inicie novamente:**
   ```bash
   cd backend
   npm run dev
   ```

3. **Você deve ver:**
   ```
   ✅ Connected to database
   ✅ Themes seeded successfully (se os temas foram inseridos)
   ```

   **SEM** erros de "table does not exist"!

---

## 🔍 Verificar no PostgreSQL

Conecte ao banco e execute:

```sql
\dt
```

Ou:

```sql
SELECT table_name 
FROM information_schema.tables 
WHERE table_schema = 'public';
```

Você deve ver as 5 tabelas listadas!

---

## 📁 Localização do Script

O script está em:
```
Redmax-main/backend/CRIAR_TABELAS_COMPLETO.sql
```

---

**Execute o script SQL e me avise se funcionou!** 😊
