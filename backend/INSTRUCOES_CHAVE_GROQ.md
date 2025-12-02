# 🔑 INSTRUÇÕES: Adicionar Chave do Groq

## ✅ SUA CHAVE DO GROQ

```
GROQ_API_KEY=gsk_SUA_CHAVE_GROQ_AQUI
```

---

## 📝 PASSOS PARA ADICIONAR

### 1️⃣ Abrir o arquivo `.env`

Abra o arquivo `backend/.env` no editor de texto.

### 2️⃣ Adicionar no final do arquivo

Copie e cole estas linhas **no final** do arquivo `.env`:

```env
# Groq API (GRATUITA)
GROQ_API_KEY=gsk_SUA_CHAVE_GROQ_AQUI
GROQ_MODEL=llama-3.1-70b-versatile
```

### 3️⃣ Salvar e Reiniciar

1. **Salve** o arquivo `.env`
2. **Pare** o backend (Ctrl+C no terminal)
3. **Inicie** novamente:
   ```bash
   cd backend
   npm run dev
   ```

### 4️⃣ Verificar

No terminal, você deve ver:
```
✅ Groq AI Service initialized with model: llama-3.1-70b-versatile
```

---

## ⚠️ IMPORTANTE

- ✅ Não coloque espaços antes ou depois do `=`
- ✅ Não coloque aspas ao redor da chave
- ✅ Copie a chave exatamente como está

---

## ✅ PRONTO!

Agora o sistema usará o Groq para avaliar as redações! 🚀

