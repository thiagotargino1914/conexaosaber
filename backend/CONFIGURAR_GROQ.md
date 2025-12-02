# 🔑 Configurar Chave do Groq

## ✅ Sua Chave do Groq

Adicione esta linha no arquivo `backend/.env`:

```env
GROQ_API_KEY=gsk_SUA_CHAVE_GROQ_AQUI
```

## 📝 Passo a Passo

1. Abra o arquivo `backend/.env` no editor de texto
2. Adicione a linha acima (ou substitua se já existir)
3. Salve o arquivo
4. Reinicie o backend

## 🚀 Após Configurar

Reinicie o backend:

```bash
cd backend
npm run dev
```

Você deve ver no terminal:
```
✅ Groq AI Service initialized with model: llama-3.1-70b-versatile
```

## ⚙️ Configuração Opcional

Se quiser usar outro modelo, adicione também:

```env
GROQ_MODEL=llama-3.1-70b-versatile
```

Modelos disponíveis:
- `llama-3.1-70b-versatile` (padrão - recomendado)
- `llama-3.1-8b-instant` (mais rápido)
- `mixtral-8x7b-32768` (alternativa)

## ✅ Pronto!

Agora o sistema usará o Groq automaticamente para avaliar as redações!

