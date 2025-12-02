# ✅ Modelos Configurados - Todos Gratuitos!

## 🎯 Modelos Gratuitos que Você Está Usando

### 1. **Groq** (Principal - Primeira Opção)
- ✅ **Modelo:** `llama-3.1-70b-versatile`
- ✅ **Status:** 100% Gratuito
- ✅ **Velocidade:** Muito rápido
- ✅ **Prioridade:** Primeiro

### 2. **Gemini** (Backup - Segunda Opção)
- ✅ **Modelo:** `gemini-1.5-flash`
- ✅ **Status:** Versão Gratuita do Gemini
- ✅ **Velocidade:** Rápido
- ✅ **Prioridade:** Backup (se Groq falhar)

---

## 📝 Configuração no `backend/.env`

Adicione no arquivo `backend/.env`:

```env
# Groq API (GRATUITA - Primeira opção)
GROQ_API_KEY=gsk_SUA_CHAVE_GROQ_AQUI
GROQ_MODEL=llama-3.1-70b-versatile

# Google Gemini API (GRATUITA - Fallback)
GEMINI_API_KEY=SUA_CHAVE_GEMINI_AQUI
GEMINI_MODEL=gemini-1.5-flash
```

---

## ✅ Importante

- ✅ **groq** = Sempre gratuito (principal)
- ✅ **gemini-1.5-flash** = Versão gratuita do Gemini (backup)
- ✅ Ambos são modelos **100% gratuitos**!

---

## 🚀 Como Funciona

1. Sistema tenta **Groq primeiro** (gratuito)
2. Se Groq falhar, tenta **Gemini** (também gratuito)
3. Se ambos falharem, mostra erro

---

**Todos os modelos configurados são GRATUITOS!** 🎉

