# 🔧 Solução: Erro "Failed to fetch" ao criar conta

## ❌ O Problema

Quando você tenta criar uma conta, aparece "Failed to fetch". Isso significa que o **frontend não consegue se conectar ao backend**.

---

## ✅ Solução Passo a Passo

### **1. Verificar se o backend está rodando**

Abra um terminal e execute:

```bash
cd backend
npm run dev
```

Você deve ver algo como:
```
🚀 Server running on port 3333
✅ Connected to database
```

**Se o backend não estiver rodando, o frontend não consegue fazer requisições!**

---

### **2. Verificar a URL da API**

Verifique o arquivo `.env.local` na **raiz do projeto** (não dentro de `backend/`):

```env
NEXT_PUBLIC_API_URL=http://localhost:3333
```

**Importante:** A porta deve ser **3333** (padrão do backend).

---

### **3. Verificar a porta do backend**

Verifique o arquivo `backend/.env`:

```env
PORT=3333
```

**Deve ser a mesma porta** que está no `.env.local` do frontend.

---

### **4. Verificar CORS**

No arquivo `backend/.env`, verifique:

```env
CORS_ORIGIN=http://localhost:3000
FRONTEND_URL=http://localhost:3000
```

**Se o frontend estiver em outra porta** (ex: 3001), ajuste o `CORS_ORIGIN`.

---

### **5. Testar se o backend responde**

Abra no navegador:

```
http://localhost:3333/health
```

Deve retornar:
```json
{
  "success": true,
  "message": "API is running"
}
```

**Se não funcionar**, o backend não está rodando corretamente.

---

## 🔍 Checklist Rápido

Verifique se:

- [ ] Backend está rodando? (`npm run dev` na pasta `backend/`)
- [ ] Frontend está rodando? (`npm run dev` na raiz)
- [ ] `.env.local` tem `NEXT_PUBLIC_API_URL=http://localhost:3333`
- [ ] `backend/.env` tem `PORT=3333`
- [ ] `backend/.env` tem `CORS_ORIGIN=http://localhost:3000`
- [ ] Backend responde em `http://localhost:3333/health`

---

## 🚨 Erros Comuns

### Erro: Backend não está rodando

**Solução:**
```bash
cd backend
npm run dev
```

---

### Erro: Porta diferente

**Verifique:**
- `.env.local`: `NEXT_PUBLIC_API_URL=http://localhost:3333`
- `backend/.env`: `PORT=3333`

---

### Erro: CORS bloqueado

**Solução:** Verifique `CORS_ORIGIN` no `backend/.env`:

```env
CORS_ORIGIN=http://localhost:3000
```

Se o frontend estiver em outra porta, ajuste.

---

## 💡 Teste Rápido

1. Abra o navegador em: `http://localhost:3333/health`
   - Se funcionar → Backend está OK
   - Se não funcionar → Backend não está rodando

2. Abra o console do navegador (F12) e veja os erros
   - Erro de rede → Backend não está rodando
   - Erro de CORS → Verificar configuração CORS

---

## 📝 Ordem de Inicialização

1. **Primeiro:** Inicie o backend
   ```bash
   cd backend
   npm run dev
   ```

2. **Depois:** Inicie o frontend (em outro terminal)
   ```bash
   npm run dev
   ```

---

## ✅ Solução Mais Comum

**99% dos casos:** O backend simplesmente não está rodando!

**Solução:**
```bash
cd backend
npm run dev
```

Aguarde aparecer: `🚀 Server running on port 3333`

Depois tente criar a conta novamente.

