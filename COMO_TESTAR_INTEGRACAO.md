# 🧪 Como Testar a Integração Frontend-Backend

## ✅ O que foi implementado

1. ✅ **Serviços de API** completos (auth, themes, essays)
2. ✅ **Contexto de Autenticação** 
3. ✅ **Página de Nova Redação** integrada com API
4. ✅ **Componentes atualizados** (Button com disabled, Providers com Auth)

---

## 🚀 Como Testar Agora

### Passo 1: Configurar Variável de Ambiente

Crie o arquivo `.env.local` na **raiz do projeto frontend** (mesmo nível do `package.json`):

```env
NEXT_PUBLIC_API_URL=http://localhost:3333
```

### Passo 2: Verificar se Backend Está Rodando

O backend deve estar rodando em: http://localhost:3333

Teste no navegador:
- http://localhost:3333/health
- http://localhost:3333/api/themes/random

### Passo 3: Iniciar Frontend

Em um novo terminal:

```bash
npm run dev
```

Acesse: http://localhost:3000

### Passo 4: Testar Criação de Redação

**⚠️ ATENÇÃO:** Para testar completamente, você precisa:

1. **Fazer login primeiro** (páginas de login/cadastro ainda precisam ser atualizadas)

**OU**

2. **Testar diretamente via API** (usando Postman ou curl):

```bash
# 1. Registrar usuário
curl -X POST http://localhost:3333/api/auth/register \
  -H "Content-Type: application/json" \
  -d '{
    "name": "Teste",
    "email": "teste@teste.com",
    "password": "senha123",
    "confirmPassword": "senha123"
  }'

# 2. Fazer login (copie o accessToken da resposta)
curl -X POST http://localhost:3333/api/auth/login \
  -H "Content-Type: application/json" \
  -d '{
    "email": "teste@teste.com",
    "password": "senha123"
  }'

# 3. Abrir o navegador DevTools (F12)
# 4. Ir em Application > Local Storage
# 5. Adicionar: key="accessToken", value="[token_copiado]"
# 6. Recarregar a página
```

---

## 📝 Fluxo de Teste Completo

### 1. Acessar Nova Redação
- Ir para: http://localhost:3000/redacoes/nova
- **O tema será carregado automaticamente** ✅

### 2. Escrever Redação
- Digitar um título (opcional)
- Escrever o conteúdo da redação

### 3. Avaliar Redação
- Clicar em **"Avaliar agora"**
- A redação será:
  1. Salva no backend
  2. Avaliada pela IA (Gemini)
  3. Redirecionada para a página de resultado

### 4. Ver Resultado
- Será redirecionado para `/redacoes/[id]/resultado`
- ⚠️ Esta página ainda precisa ser atualizada para exibir os dados da API

---

## 🔍 Verificar se Está Funcionando

### Logs no Terminal do Backend

Ao avaliar uma redação, você deve ver:
```
✅ Connected to database
✅ Themes seeded successfully
[... requisições da API ...]
```

### Logs no Navegador (DevTools)

Abra o Console (F12) e verifique:
- Requisições para a API aparecem na aba "Network"
- Erros aparecem no Console

---

## ⚠️ Problemas Comuns

### 1. Erro: "Cannot GET /redacoes/nova"
**Solução:** O frontend não está rodando ou a rota está errada

### 2. Erro: "Failed to fetch"
**Solução:** 
- Backend não está rodando (verifique http://localhost:3333/health)
- CORS não está configurado (verifique `backend/src/middlewares/cors.ts`)

### 3. Erro: "Unauthorized" ou "401"
**Solução:** 
- Token não está configurado
- Faça login novamente ou configure o token manualmente no localStorage

### 4. Tema não carrega
**Solução:**
- Verifique se o backend está rodando
- Verifique se há temas no banco (20 temas devem ter sido inseridos)
- Verifique o console do navegador para erros

---

## 📋 Checklist de Teste

- [ ] Backend rodando na porta 3333
- [ ] Frontend rodando na porta 3000
- [ ] Arquivo `.env.local` criado com `NEXT_PUBLIC_API_URL`
- [ ] Tema carrega automaticamente na página de nova redação
- [ ] É possível escrever redação
- [ ] Botão "Avaliar agora" funciona
- [ ] Redação é salva no banco
- [ ] Redação é avaliada pela IA
- [ ] Redirecionamento para página de resultado funciona

---

## 🎯 Próximos Passos

1. **Atualizar páginas de Login/Cadastro** para usar os serviços de autenticação
2. **Atualizar página de Listagem** para mostrar redações do usuário
3. **Atualizar página de Resultado** para exibir dados da avaliação
4. **Adicionar tratamento de erros** mais robusto

---

**Agora você pode testar a criação e avaliação de redações!** 🚀

