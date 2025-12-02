# ✅ Solução: Erro ao Avaliar Redação com IA

## 🔍 O Problema

Ao clicar em "Avaliar agora", aparece: **"Erro ao avaliar redação com IA. Tente novamente."**

---

## ✅ Solução Passo a Passo

### **1. Verificar se a chave do Gemini está configurada**

Abra o arquivo `backend/.env` e verifique se tem:

```env
GEMINI_API_KEY=SUA_CHAVE_GEMINI_AQUI
```

**Se não tiver**, adicione essa linha.

---

### **2. Reiniciar o backend**

Após configurar a chave, **reinicie o backend**:

1. Pare o backend (Ctrl+C no terminal)
2. Inicie novamente:
   ```bash
   cd backend
   npm run dev
   ```

---

### **3. Verificar se o Gemini foi inicializado**

No terminal do backend, procure por:

✅ **Deve aparecer:**
```
✅ Google Gemini AI initialized successfully
🚀 Server running on port 3333
```

❌ **Se aparecer:**
```
⚠️ GEMINI_API_KEY not configured. AI evaluation will not work.
```

Significa que a chave **não está sendo lida**. Verifique:
- Se o arquivo `.env` está na pasta `backend/`
- Se não há espaços antes ou depois da chave
- Se o nome da variável está correto: `GEMINI_API_KEY`

---

### **4. Testar novamente**

Agora tente avaliar a redação novamente. Se ainda der erro, verifique os logs do backend.

---

## 🚨 Erros Comuns

### **Erro: "Serviço de IA não configurado"**
- ✅ Adicione `GEMINI_API_KEY` no `backend/.env`
- ✅ Reinicie o backend

### **Erro: "Timeout na avaliação"**
- A redação pode estar muito longa
- Verifique sua conexão com a internet
- Tente novamente

### **Erro: "Limite de requisições atingido"**
- Aguarde alguns minutos
- A chave pode ter atingido o limite diário

---

## 📋 Checklist Rápido

- [ ] `GEMINI_API_KEY=SUA_CHAVE_GEMINI_AQUI` está no `backend/.env`?
- [ ] Backend foi reiniciado após adicionar a chave?
- [ ] Mensagem "✅ Google Gemini AI initialized successfully" aparece?
- [ ] Backend está rodando na porta 3333?

---

## 💡 Se Ainda Não Funcionar

1. **Veja os logs do backend** - eles mostram o erro exato
2. **Abra o console do navegador** (F12) - veja o erro completo
3. **Verifique se a chave está correta** - copie e cole novamente

---

**Na maioria dos casos, o problema é que a chave não está configurada ou o backend não foi reiniciado!**

