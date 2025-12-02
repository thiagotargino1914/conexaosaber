# 🔑 Onde Colocar a Chave da Google AI Studio (Gemini)

## 📍 Locais Onde a Chave Deve Ser Configurada

Você precisa configurar a chave em **2 lugares** (ou apenas 1 se usar só Node.js):

### 1️⃣ Backend Node.js (OBRIGATÓRIO)
**Arquivo:** `backend/.env`

**Linha a adicionar:**
```env
GEMINI_API_KEY=sua-chave-aqui
```

### 2️⃣ Serviço Python (OPCIONAL - mas recomendado)
**Arquivo:** `backend/python-service/.env`

**Linha a adicionar:**
```env
GEMINI_API_KEY=sua-chave-aqui
```

---

## 🚀 Opção Rápida: Eu Configuro para Você!

**Basta me informar a chave da API e eu configuro os arquivos automaticamente!**

Se preferir, pode dizer algo como:
- "Minha chave é: AIzaSy..."
- Ou colar a chave diretamente

Eu vou:
1. ✅ Criar o arquivo `backend/.env` com a chave
2. ✅ Criar o arquivo `backend/python-service/.env` com a chave
3. ✅ Garantir que está tudo configurado corretamente

---

## 📝 Opção Manual: Passo a Passo

### Passo 1: Configurar Backend Node.js

1. Vá para a pasta: `Redmax-main/Redmax-main/backend/`
2. Crie um arquivo chamado `.env` (se não existir)
3. Adicione ou edite esta linha:
   ```env
   GEMINI_API_KEY=cole-sua-chave-aqui
   ```

**Exemplo completo do arquivo `backend/.env`:**

```env
# Server
NODE_ENV=development
PORT=3333

# Database
DATABASE_URL="postgresql://postgres:postgres@localhost:5432/redamax_db?schema=public"

# JWT Secrets
ACCESS_TOKEN_SECRET=your-super-secret-access-token-key-change-in-production-min-32-chars
REFRESH_TOKEN_SECRET=your-super-secret-refresh-token-key-change-in-production-min-32-chars

# JWT Expiration
ACCESS_TOKEN_EXPIRES_IN=900
REFRESH_TOKEN_EXPIRES_IN=2592000

# Email Configuration
SMTP_HOST=smtp.mailtrap.io
SMTP_PORT=2525
SMTP_USER=your-mailtrap-user
SMTP_PASS=your-mailtrap-password
SMTP_FROM_EMAIL=noreply@redaia.com
SMTP_FROM_NAME=RedaIA

# Frontend URL
FRONTEND_URL=http://localhost:3000
CORS_ORIGIN=http://localhost:3000

# Rate Limiting
RATE_LIMIT_WINDOW_MS=900000
RATE_LIMIT_MAX_REQUESTS=100

# Google Gemini AI
GEMINI_API_KEY=COLE_SUA_CHAVE_AQUI
GEMINI_MODEL=gemini-1.5-flash
```

### Passo 2: Configurar Serviço Python (Opcional)

1. Vá para a pasta: `Redmax-main/Redmax-main/backend/python-service/`
2. Crie um arquivo chamado `.env`
3. Adicione:
   ```env
   GEMINI_API_KEY=cole-sua-chave-aqui
   GEMINI_MODEL=gemini-1.5-flash
   PYTHON_SERVICE_PORT=8000
   ```

**Exemplo completo do arquivo `backend/python-service/.env`:**

```env
GEMINI_API_KEY=COLE_SUA_CHAVE_AQUI
GEMINI_MODEL=gemini-1.5-flash
PYTHON_SERVICE_PORT=8000
```

---

## ✅ Verificar se Funcionou

### Teste 1: Backend Node.js

1. Inicie o backend:
   ```bash
   cd backend
   npm run dev
   ```

2. Procure nos logs por:
   ```
   ✅ Google Gemini AI initialized successfully
   ```

### Teste 2: Serviço Python (se estiver usando)

1. Inicie o serviço Python:
   ```bash
   cd backend/python-service
   python main.py
   ```

2. Procure nos logs por:
   ```
   ✅ Google Gemini AI configured with model: gemini-1.5-flash
   ```

---

## 🔒 Segurança

⚠️ **IMPORTANTE:**
- Os arquivos `.env` **NÃO** devem ser commitados no Git
- Eles já estão no `.gitignore` (protegidos)
- **NUNCA** compartilhe sua chave publicamente

---

## 📋 Resumo

1. **Backend Node.js:** Crie `backend/.env` e adicione `GEMINI_API_KEY=sua-chave`
2. **Serviço Python (opcional):** Crie `backend/python-service/.env` e adicione `GEMINI_API_KEY=sua-chave`

**Ou simplesmente me informe a chave e eu configuro tudo para você! 😊**

