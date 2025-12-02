# Configuração da API do Google Gemini

O RedaIA usa o Google Gemini AI para avaliar as redações dos alunos. Este guia explica como obter e configurar a chave de API.

## Passo a Passo

### 1. Acesse o Google AI Studio

1. Acesse: https://aistudio.google.com/app/apikey
2. Faça login com sua conta Google (pode usar uma conta pessoal)
3. Clique em "Create API Key" (Criar chave de API)

### 2. Escolha o projeto

- Se você já tem um projeto no Google Cloud, selecione-o
- Caso contrário, será criado um novo projeto automaticamente

### 3. Copie a chave de API

- A chave será gerada e exibida na tela
- **IMPORTANTE:** Copie a chave imediatamente, pois ela não será mostrada novamente

### 4. Configure no backend

Adicione a chave no arquivo `.env` do backend:

```env
GEMINI_API_KEY=sua-chave-api-aqui
```

### 5. Reinicie o servidor

Após adicionar a variável de ambiente, reinicie o servidor backend:

```bash
cd backend
npm run dev
```

## Observações

- A API do Gemini tem uma cota gratuita generosa, suficiente para uso em desenvolvimento e testes
- Para produção, verifique as políticas de uso e limites da Google
- A chave deve ser mantida em segredo e nunca ser commitada no Git
- O arquivo `.env` já está no `.gitignore` e não será versionado

## Verificação

Após configurar, você pode verificar se está funcionando tentando avaliar uma redação. Se houver algum problema, verifique os logs do servidor.

## Alternativas

Se preferir usar outra API de IA, você pode:

1. Modificar o arquivo `src/services/aiEvaluationService.ts`
2. Adaptar para usar outra API (OpenAI, Claude, etc.)
3. Ajustar o prompt e o parsing da resposta conforme necessário

