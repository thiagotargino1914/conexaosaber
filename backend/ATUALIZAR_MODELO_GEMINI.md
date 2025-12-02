# 📝 Atualizar Modelo do Gemini no .env

## 🔧 O Que Fazer

O arquivo `.env` ainda tem `gemini-1.5-flash` configurado, mas o código agora usa `gemini-pro` como padrão.

Para deixar explícito, atualize no arquivo `backend/.env`:

**Mude esta linha:**
```env
GEMINI_MODEL=gemini-1.5-flash
```

**Para:**
```env
GEMINI_MODEL=gemini-pro
```

---

## ✅ Ou Deixe Padrão

Você também pode **remover** a linha `GEMINI_MODEL` do `.env` e o código usará `gemini-pro` automaticamente.

---

**O importante é reiniciar o backend após qualquer mudança!** ✅

