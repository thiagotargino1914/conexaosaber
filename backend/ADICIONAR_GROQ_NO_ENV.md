# 🔑 Adicionar Chave do Groq no .env

## ✅ Importante: Você Pode Ter AMBAS as Chaves!

Mantenha **AMBAS as chaves** no arquivo `.env`:
- ✅ **Groq** (primeira opção - mais rápido)
- ✅ **Gemini** (backup - caso Groq falhe)

---

## 📝 Adicione Estas Linhas no `backend/.env`

Adicione estas linhas **JUNTO com as linhas do Gemini** que você já tem:

```env
# Groq API (GRATUITA - Primeira opção)
GROQ_API_KEY=gsk_SUA_CHAVE_GROQ_AQUI
GROQ_MODEL=llama-3.1-70b-versatile

# Google Gemini API (Fallback - já configurada)
GEMINI_API_KEY=SUA_CHAVE_GEMINI_AQUI
GEMINI_MODEL=gemini-1.5-flash
```

---

## 📋 Exemplo Completo do `.env`

Seu arquivo deve ter algo assim:

```env
# ... suas outras configurações ...

# Groq API (GRATUITA - Primeira opção)
GROQ_API_KEY=gsk_SUA_CHAVE_GROQ_AQUI
GROQ_MODEL=llama-3.1-70b-versatile

# Google Gemini API (Fallback)
GEMINI_API_KEY=SUA_CHAVE_GEMINI_AQUI
GEMINI_MODEL=gemini-1.5-flash
```

---

## ✅ Vantagens de Ter Ambas

1. **Groq primeiro** - Mais rápido e gratuito
2. **Gemini como backup** - Se Groq falhar, usa Gemini automaticamente
3. **Maior confiabilidade** - Sistema sempre funciona

---

## 🚀 Após Adicionar

1. Salve o arquivo `.env`
2. Reinicie o backend:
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

**Tudo certo! Adicione as linhas do Groq junto com as do Gemini!** 🎉

