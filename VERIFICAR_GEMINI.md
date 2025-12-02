# 🔍 Verificar Configuração do Gemini

## ❌ Erro: "Erro ao avaliar redação com IA"

Este erro geralmente significa que o serviço de IA não está configurado corretamente.

---

## ✅ Verificações Necessárias

### 1. **A chave do Gemini está configurada?**

Verifique o arquivo `backend/.env`:

```env
GEMINI_API_KEY=SUA_CHAVE_GEMINI_AQUI
```

**Importante:** A chave deve estar no arquivo `.env` dentro da pasta `backend/`.

---

### 2. **O backend está rodando?**

Certifique-se de que o backend está rodando:

```bash
cd backend
npm run dev
```

Você deve ver:
```
✅ Google Gemini AI initialized successfully
🚀 Server running on port 3333
```

**Se não aparecer "Google Gemini AI initialized successfully"**, a chave não está configurada ou está incorreta.

---

### 3. **Verificar se a chave está sendo lida**

No terminal do backend, procure por:

- ✅ `✅ Google Gemini AI initialized successfully` → Chave OK
- ⚠️ `⚠️ GEMINI_API_KEY not configured` → Chave não configurada

---

### 4. **Reiniciar o backend após configurar a chave**

Se você acabou de adicionar a chave:

1. **Pare o backend** (Ctrl+C)
2. **Inicie novamente:**
   ```bash
   cd backend
   npm run dev
   ```

---

## 🔧 Como Configurar

### Passo 1: Editar o arquivo `.env`

Abra o arquivo `backend/.env` e adicione:

```env
GEMINI_API_KEY=SUA_CHAVE_GEMINI_AQUI
```

### Passo 2: Reiniciar o backend

```bash
cd backend
npm run dev
```

### Passo 3: Verificar a inicialização

Procure por esta mensagem:
```
✅ Google Gemini AI initialized successfully
```

---

## 🚨 Outras Possíveis Causas

### Erro de Quota/Rate Limit

Se aparecer erro sobre "quota" ou "rate limit":
- A chave do Gemini pode ter atingido o limite de requisições
- Aguarde alguns minutos e tente novamente

### Erro de Timeout

Se aparecer "Timeout na avaliação":
- A redação pode estar muito longa
- Tente com uma redação menor
- Verifique sua conexão com a internet

---

## ✅ Checklist

- [ ] `GEMINI_API_KEY` está no arquivo `backend/.env`?
- [ ] Backend está rodando?
- [ ] Mensagem "✅ Google Gemini AI initialized successfully" aparece?
- [ ] Reiniciou o backend após adicionar a chave?
- [ ] A chave está correta (sem espaços extras)?

---

## 💡 Dica

Se ainda não funcionar:

1. **Verifique os logs do backend** - eles mostram o erro exato
2. **Verifique se a chave está correta** - copie e cole novamente
3. **Certifique-se de que não há espaços** antes ou depois da chave no `.env`

