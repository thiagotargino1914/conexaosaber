# ✅ Como Adicionar a Chave do Groq (Mantendo a do Gemini)

## 🎯 Você Fez Certo em Manter a do Gemini!

**É PERFEITO ter ambas as chaves configuradas!** O sistema usa Groq primeiro e Gemini como backup.

---

## 📝 Passo a Passo

### 1️⃣ Abrir o arquivo `backend/.env`

Abra o arquivo onde você já tem a chave do Gemini.

### 2️⃣ Adicionar as Linhas do Groq

Adicione estas linhas **JUNTO com as linhas do Gemini** que você já tem:

```env
# Groq API (GRATUITA - Primeira opção)
GROQ_API_KEY=gsk_SUA_CHAVE_GROQ_AQUI
GROQ_MODEL=llama-3.1-70b-versatile

# Google Gemini API (Fallback - Backup)
GEMINI_API_KEY=SUA_CHAVE_GEMINI_AQUI
GEMINI_MODEL=gemini-1.5-flash
```

---

## 📋 Exemplo do Seu `.env` Completo

Seu arquivo `backend/.env` deve ter algo assim:

```env
# ... suas outras configurações (DATABASE_URL, JWT, etc) ...

# Groq API (GRATUITA - Primeira opção)
GROQ_API_KEY=gsk_SUA_CHAVE_GROQ_AQUI
GROQ_MODEL=llama-3.1-70b-versatile

# Google Gemini API (Fallback)
GEMINI_API_KEY=SUA_CHAVE_GEMINI_AQUI
GEMINI_MODEL=gemini-1.5-flash
```

---

## ✅ Resumo

- ✅ **Mantenha a chave do Gemini** que você já tem
- ✅ **Adicione a chave do Groq** junto com ela
- ✅ Ambas podem estar no mesmo arquivo `.env`
- ✅ Sistema usará Groq primeiro, Gemini como backup

---

## 🚀 Após Adicionar

1. **Salve** o arquivo `.env`
2. **Reinicie** o backend:
   ```bash
   cd backend
   npm run dev
   ```

Você deve ver no terminal:
```
✅ Groq AI Service initialized with model: llama-3.1-70b-versatile
✅ Google Gemini AI initialized successfully
```

---

## 💡 Por Que Ter Ambas?

- 🚀 **Groq** = Mais rápido e gratuito (usa primeiro)
- 🔄 **Gemini** = Backup automático (se Groq falhar)
- ✅ **Resultado** = Sistema sempre funcionando!

---

**Tudo certo! Adicione a chave do Groq junto com a do Gemini!** 🎉

