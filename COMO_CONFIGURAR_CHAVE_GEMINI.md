# 🔑 Como Configurar a Chave da Google AI Studio (Gemini)

## 📍 Locais Onde a Chave Deve Ser Configurada

Você precisa configurar a chave em **2 lugares** diferentes:

### 1️⃣ Backend Node.js
**Arquivo:** `backend/.env`

### 2️⃣ Serviço Python (Opcional, mas recomendado)
**Arquivo:** `backend/python-service/.env`

---

## 📝 Passo a Passo

### Opção A: Informe a chave e eu configuro para você

Envie a chave e informo que vou adicioná-la nos arquivos corretos!

### Opção B: Configure manualmente

#### Passo 1: Criar/Editar `backend/.env`

1. Vá para a pasta `backend/`
2. Se não existir, crie um arquivo chamado `.env`
3. Adicione ou edite a linha:

```env
GEMINI_API_KEY=sua-chave-aqui
```

**Arquivo completo de exemplo:**

```env
# Server
NODE_ENV=development
PORT=3333

# Database
DATABASE_URL="postgresql://postgres:postgres@localhost:5432/redamax_db?schema=public"

# JWT Secrets
ACCESS_TOKEN_SECRET=sua-chave-secreta-access-token-min-32-caracteres-aqui
REFRESH_TOKEN_SECRET=sua-chave-secreta-refresh-token-min-32-caracteres-aqui

# JWT Expiration
ACCESS_TOKEN_EXPIRES_IN=900
REFRESH_TOKEN_EXPIRES_IN=2592000

# Email Configuration (SMTP)
SMTP_HOST=smtp.mailtrap.io
SMTP_PORT=2525
SMTP_USER=seu-usuario-mailtrap
SMTP_PASS=sua-senha-mailtrap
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

# Python Service (opcional - só se usar o serviço Python)
PYTHON_AI_SERVICE_URL=http://localhost:8000
```

#### Passo 2: Criar/Editar `backend/python-service/.env` (Opcional)

1. Vá para a pasta `backend/python-service/`
2. Crie um arquivo chamado `.env`
3. Adicione:

```env
GEMINI_API_KEY=COLE_SUA_CHAVE_AQUI
GEMINI_MODEL=gemini-1.5-flash
PYTHON_SERVICE_PORT=8000
```

---

## 🔒 Segurança Importante

⚠️ **NUNCA** faça commit do arquivo `.env` no Git!  
✅ Os arquivos `.env` já estão no `.gitignore` e não serão versionados

---

## ✅ Como Verificar se Está Funcionando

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

3. Ou acesse: http://localhost:8000/health

---

## 🆘 Problemas Comuns

### Erro: "GEMINI_API_KEY not configured"

**Solução:** Verifique se:
- O arquivo `.env` existe na pasta correta
- A variável está escrita exatamente como `GEMINI_API_KEY` (sem espaços)
- A chave foi copiada corretamente (sem espaços extras)

### Erro: "Invalid API Key"

**Solução:** 
- Verifique se a chave está correta
- Certifique-se de que copiou a chave completa
- Tente gerar uma nova chave no Google AI Studio

---

## 📞 Precisa de Ajuda?

Se preferir, pode me informar a chave e eu configuro os arquivos para você! 

Ou se tiver dúvidas, me avise!

