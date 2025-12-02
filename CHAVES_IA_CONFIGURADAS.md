# ✅ Configuração de Chaves de IA - Groq + Gemini

## 🎯 Você Pode Ter AMBAS!

Você **PODE e DEVE** ter ambas as chaves configuradas no arquivo `.env`:

- ✅ **Groq** (primeira opção - gratuita)
- ✅ **Gemini** (fallback - backup)

---

## 📝 Configuração no `backend/.env`

Adicione estas linhas no arquivo `backend/.env`:

```env
# Groq API (GRATUITA - Primeira opção)
GROQ_API_KEY=gsk_SUA_CHAVE_GROQ_AQUI
GROQ_MODEL=llama-3.1-70b-versatile

# Google Gemini API (Fallback - Backup)
GEMINI_API_KEY=sua-chave-gemini-aqui
GEMINI_MODEL=gemini-1.5-flash
```

---

## ✅ Vantagens de Ter Ambas

1. **Maior Confiabilidade** - Se Groq falhar, usa Gemini automaticamente
2. **Performance** - Groq é mais rápido (tenta primeiro)
3. **Backup** - Gemini como plano B se Groq estiver indisponível
4. **Flexibilidade** - Pode escolher qual usar conforme necessário

---

## 🔄 Como Funciona

```
1. Sistema tenta usar Groq → ✅ Se funcionar, usa Groq
                           ❌ Se falhar, vai para passo 2

2. Sistema tenta usar Python/Gemini → ✅ Se funcionar, usa Gemini
                                      ❌ Se falhar, mostra erro
```

---

## 📋 Exemplo Completo do `.env`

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

## ✅ Resumo

- ✅ **Mantenha AMBAS as chaves** no `.env`
- ✅ Groq será usado primeiro (mais rápido)
- ✅ Gemini será usado como backup
- ✅ Isso garante maior confiabilidade

**Tudo certo! Você fez certo em manter a do Gemini também!** 🎉

