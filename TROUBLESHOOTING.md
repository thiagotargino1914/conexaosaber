# 🔧 Solução de Problemas - "Failed to fetch"

## ❌ Erro: "Failed to fetch" ao criar conta

Este erro geralmente significa que o frontend não consegue se conectar ao backend.

### ✅ Verificações Necessárias

#### 1. **Backend está rodando?**

Abra um terminal e execute:

```bash
cd backend
npm run dev
```

O backend deve iniciar e mostrar:
```
🚀 Server running on port 3333
✅ Connected to database
```

**Se não estiver rodando**, o frontend não consegue fazer requisições.

---

#### 2. **URL da API está correta?**

Verifique o arquivo `.env.local` na raiz do projeto (não dentro de `backend/`):

```env
NEXT_PUBLIC_API_URL=http://localhost:3333
```

**A porta deve ser 3333** (padrão do backend).

---

#### 3. **Backend está na porta correta?**

Verifique o arquivo `backend/.env`:

```env
PORT=3333
```

**Deve ser a mesma porta** que está no `.env.local` do frontend.

---

#### 4. **CORS está configurado?**

Verifique no `backend/.env`:

```env
CORS_ORIGIN=http://localhost:3000
FRONTEND_URL=http://localhost:3000
```

**Se o frontend estiver em outra porta**, ajuste o `CORS_ORIGIN`.

---

#### 5. **Banco de dados está conectado?**

O backend precisa estar conectado ao PostgreSQL. Verifique se:

- PostgreSQL está rodando
- O `DATABASE_URL` no `backend/.env` está correto
- As tabelas foram criadas

---

## 🔍 Como Diagnosticar

### Passo 1: Verificar se o backend responde

Abra no navegador ou use curl:

```
http://localhost:3333/health
```

Deve retornar:
```json
{
  "success": true,
  "message": "API is running",
  "timestamp": "..."
}
```

**Se não funcionar**, o backend não está rodando corretamente.

---

### Passo 2: Verificar no console do navegador

Abra o DevTools (F12) e vá na aba **Console**. Veja se há erros de CORS ou conexão.

---

### Passo 3: Verificar na aba Network

No DevTools, vá na aba **Network** e tente criar a conta novamente. Veja:

- Se a requisição foi feita para `http://localhost:3333/api/auth/register`
- Qual o status da resposta
- Se há erro de CORS

---

## ✅ Soluções

### Solução 1: Reiniciar o backend

```bash
# Parar o backend (Ctrl+C)
# Depois iniciar novamente
cd backend
npm run dev
```

---

### Solução 2: Verificar variáveis de ambiente

**Frontend** (`.env.local` na raiz):
```env
NEXT_PUBLIC_API_URL=http://localhost:3333
```

**Backend** (`backend/.env`):
```env
PORT=3333
CORS_ORIGIN=http://localhost:3000
FRONTEND_URL=http://localhost:3000
DATABASE_URL="postgresql://APIenem:99@localhost:5432/APIenem"
```

---

### Solução 3: Verificar se nenhum outro processo está usando a porta 3333

No Windows:
```cmd
netstat -ano | findstr :3333
```

Se encontrar algum processo, pare-o ou use outra porta.

---

### Solução 4: Reiniciar o frontend

```bash
# Parar o frontend (Ctrl+C)
# Depois iniciar novamente
npm run dev
```

---

## 🚨 Erros Comuns

### "Failed to fetch" + "NetworkError"
- **Causa**: Backend não está rodando
- **Solução**: Iniciar o backend com `npm run dev` na pasta `backend/`

### "Failed to fetch" + Erro de CORS no console
- **Causa**: CORS não configurado corretamente
- **Solução**: Verificar `CORS_ORIGIN` no `backend/.env`

### "Failed to fetch" + Timeout
- **Causa**: Backend está muito lento ou travado
- **Solução**: Reiniciar o backend

---

## 📞 Se Nada Funcionar

1. **Verifique os logs do backend** no terminal onde está rodando
2. **Verifique o console do navegador** (F12)
3. **Confirme que ambas as aplicações estão rodando**:
   - Frontend: `npm run dev` (geralmente porta 3000)
   - Backend: `cd backend && npm run dev` (porta 3333)

---

## ✅ Checklist Rápido

- [ ] Backend está rodando? (`npm run dev` na pasta `backend/`)
- [ ] Frontend está rodando? (`npm run dev` na raiz)
- [ ] `NEXT_PUBLIC_API_URL=http://localhost:3333` no `.env.local`
- [ ] `PORT=3333` no `backend/.env`
- [ ] `CORS_ORIGIN=http://localhost:3000` no `backend/.env`
- [ ] Banco de dados está conectado?
- [ ] Nenhum erro no console do navegador?
- [ ] Backend responde em `http://localhost:3333/health`?

