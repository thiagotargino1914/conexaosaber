# Documentação dos Endpoints da API

## Endpoints de Temas

### GET /api/themes/random
Retorna um tema aleatório de redação do ENEM.

**Autenticação:** Não requerida

**Resposta:**
```json
{
  "success": true,
  "data": {
    "id": "clx...",
    "title": "Desafios da educação no Brasil",
    "description": "Analise os principais desafios...",
    "category": "Educação",
    "isActive": true,
    "createdAt": "2024-01-15T10:00:00.000Z"
  }
}
```

### GET /api/themes
Retorna todos os temas ativos.

**Autenticação:** Não requerida

**Resposta:**
```json
{
  "success": true,
  "data": [...],
  "count": 20
}
```

### GET /api/themes/:id
Retorna um tema específico por ID.

**Autenticação:** Não requerida

## Endpoints de Redações

### POST /api/essays
Cria uma nova redação.

**Autenticação:** Requerida

**Body:**
```json
{
  "themeId": "clx...", // Opcional - se não fornecido, será escolhido um tema aleatório
  "title": "Minha Redação", // Opcional
  "content": "Conteúdo da redação aqui..." // Obrigatório (mínimo 100 caracteres)
}
```

**Resposta:**
```json
{
  "success": true,
  "data": {
    "id": "cly...",
    "title": "Minha Redação",
    "content": "...",
    "wordCount": 450,
    "charCount": 2500,
    "isEvaluated": false,
    "theme": {...},
    "user": {...}
  }
}
```

### GET /api/essays
Lista as redações do usuário autenticado.

**Autenticação:** Requerida

**Query Parameters (opcionais):**
- `themeId`: Filtrar por tema
- `isEvaluated`: true/false - Filtrar por status de avaliação
- `limit`: Número de resultados (padrão: 50, máximo: 100)
- `offset`: Número de resultados para pular (padrão: 0)
- `orderBy`: "createdAt" ou "totalScore" (padrão: "createdAt")
- `orderDirection`: "asc" ou "desc" (padrão: "desc")

**Resposta:**
```json
{
  "success": true,
  "data": [...],
  "pagination": {
    "total": 10,
    "limit": 50,
    "offset": 0,
    "hasMore": false
  }
}
```

### GET /api/essays/:id
Busca uma redação específica.

**Autenticação:** Requerida

**Resposta:**
```json
{
  "success": true,
  "data": {
    "id": "cly...",
    "title": "...",
    "content": "...",
    "isEvaluated": true,
    "totalScore": 740,
    "scoreC1": 150,
    "scoreC2": 180,
    "scoreC3": 160,
    "scoreC4": 140,
    "scoreC5": 110,
    "feedbackC1": "...",
    "feedbackC2": "...",
    "feedbackC3": "...",
    "feedbackC4": "...",
    "feedbackC5": "...",
    "strongPoints": ["...", "..."],
    "improvements": ["...", "..."],
    "rewriteSuggestion": "...",
    "theme": {...}
  }
}
```

### PUT /api/essays/:id
Atualiza uma redação.

**Autenticação:** Requerida

**Body (todos os campos são opcionais):**
```json
{
  "title": "Novo título",
  "content": "Novo conteúdo...",
  "themeId": "novo-tema-id"
}
```

**Nota:** Se a redação já foi avaliada, não é possível editar o conteúdo.

### POST /api/essays/:id/evaluate
Avalia uma redação usando IA (Google Gemini).

**Autenticação:** Requerida

**Resposta:**
```json
{
  "success": true,
  "data": {
    "id": "cly...",
    "isEvaluated": true,
    "totalScore": 740,
    "scoreC1": 150,
    "scoreC2": 180,
    "scoreC3": 160,
    "scoreC4": 140,
    "scoreC5": 110,
    "feedbackC1": "Feedback detalhado...",
    "strongPoints": ["...", "..."],
    "improvements": ["...", "..."],
    "evaluatedAt": "2024-01-15T10:00:00.000Z"
  },
  "message": "Redação avaliada com sucesso"
}
```

**Nota:** Requer que a GEMINI_API_KEY esteja configurada no `.env`.

### DELETE /api/essays/:id
Deleta uma redação.

**Autenticação:** Requerida

**Resposta:**
```json
{
  "success": true,
  "message": "Redação deletada com sucesso"
}
```

### GET /api/essays/statistics
Retorna estatísticas das redações do usuário.

**Autenticação:** Requerida

**Resposta:**
```json
{
  "success": true,
  "data": {
    "totalEssays": 10,
    "evaluatedEssays": 8,
    "averageScore": 750,
    "averageByCompetence": {
      "c1": 150,
      "c2": 180,
      "c3": 160,
      "c4": 140,
      "c5": 110
    },
    "recentScores": [
      {
        "score": 740,
        "date": "2024-01-15T10:00:00.000Z"
      }
    ]
  }
}
```

## Códigos de Status HTTP

- `200`: Sucesso
- `201`: Criado com sucesso
- `400`: Dados inválidos
- `401`: Não autenticado
- `403`: Não autorizado (e-mail não verificado)
- `404`: Recurso não encontrado
- `500`: Erro interno do servidor

## Autenticação

Para endpoints que requerem autenticação, inclua o header:

```
Authorization: Bearer <access_token>
```

O token de acesso é obtido através do endpoint de login em `/api/auth/login`.

