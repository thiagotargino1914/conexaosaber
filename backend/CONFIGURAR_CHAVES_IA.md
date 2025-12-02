# 🔑 Configurar Chaves de IA (Groq + Gemini)

## ✅ Você Pode Ter AMBAS as Chaves Configuradas!

O sistema funciona assim:
1. **Tenta usar Groq primeiro** (gratuito e rápido)
2. Se Groq falhar, usa **Gemini como fallback**

---

## 📝 Configuração Completa

Adicione **AMBAS as chaves** no arquivo `backend/.env`:

```env
# Groq API (GRATUITA - Primeira opção)
GROQ_API_KEY=gsk_SUA_CHAVE_GROQ_AQUI
GROQ_MODEL=llama-3.1-70b-versatile

# Google Gemini API (Fallback)
GEMINI_API_KEY=sua-chave-gemini-aqui
GEMINI_MODEL=gemini-1.5-flash
```

---

## 🎯 Exemplo Completo do `.env`

Seu arquivo `backend/.env` deve ter algo assim:

```env
# Server
NODE_ENV=development
PORT=3333

# Database
DATABASE_URL=postgresql://APIenem:99@localhost:5432/APIenem?schema=public

# JWT Secrets
ACCESS_TOKEN_SECRET=...
REFRESH_TOKEN_SECRET=...

# ... outras configurações ...

# Groq API (GRATUITA - Primeira opção)
GROQ_API_KEY=gsk_SUA_CHAVE_GROQ_AQUI
GROQ_MODEL=llama-3.1-70b-versatile

# Google Gemini API (Fallback)
GEMINI_API_KEY=sua-chave-gemini-aqui
GEMINI_MODEL=gemini-1.5-flash
```

---

## ✅ Ordem de Prioridade

O sistema tenta usar nesta ordem:

1. **Groq** (se `GROQ_API_KEY` estiver configurada) ✅ **GRATUITO**
2. **Python Service** (se estiver rodando com Gemini)
3. **Gemini Node.js** (se `GEMINI_API_KEY` estiver configurada)

---

## 📋 Checklist

- [ ] Adicionei `GROQ_API_KEY=...` no `.env`
- [ ] Adicionei `GEMINI_API_KEY=...` no `.env`
- [ ] Ambas as chaves estão no mesmo arquivo `.env`
- [ ] Reiniciei o backend

---

## 🚀 Após Configurar

Reinicie o backend:

```bash
cd backend
npm run dev
```

Você deve ver:
```
✅ Groq AI Service initialized with model: llama-3.1-70b-versatile
✅ Google Gemini AI initialized successfully
```

---

## ⚠️ Importante

- ✅ **Pode ter ambas as chaves** - é recomendado!
- ✅ Groq será usado primeiro (mais rápido e gratuito)
- ✅ Gemini será usado como backup se Groq falhar
- ✅ Isso garante mais confiabilidade no sistema

---

**Tudo certo! Mantenha ambas as chaves configuradas!** 🎉

