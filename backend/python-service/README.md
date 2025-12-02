# Serviço Python/FastAPI - Avaliação de Redações

Este serviço Python/FastAPI oferece melhor integração com a API do Google Gemini para avaliação de redações do ENEM.

## Por que Python/FastAPI?

- **Melhor integração com Gemini**: A biblioteca Python do Google oferece mais recursos
- **Performance**: FastAPI é extremamente rápido e eficiente
- **Type Safety**: Pydantic oferece validação robusta de dados
- **Isolamento**: Serviço separado permite escalar independentemente

## Requisitos

- Python 3.10 ou superior
- pip

## Instalação

1. **Criar ambiente virtual** (recomendado):

```bash
cd backend/python-service
python -m venv venv

# Windows
venv\Scripts\activate

# Linux/Mac
source venv/bin/activate
```

2. **Instalar dependências**:

```bash
pip install -r requirements.txt
```

3. **Configurar variáveis de ambiente**:

```bash
cp .env.example .env
```

Edite o arquivo `.env` e adicione sua chave da API do Gemini:

```env
GEMINI_API_KEY=sua-chave-api-aqui
GEMINI_MODEL=gemini-1.5-flash
PYTHON_SERVICE_PORT=8000
```

## Executar o Serviço

### Desenvolvimento

```bash
python main.py
```

Ou usando uvicorn diretamente:

```bash
uvicorn main:app --reload --port 8000
```

O serviço estará disponível em: `http://localhost:8000`

### Produção

```bash
uvicorn main:app --host 0.0.0.0 --port 8000 --workers 4
```

## Endpoints

### GET /health

Verifica se o serviço está funcionando.

**Resposta:**
```json
{
  "status": "healthy",
  "service": "redaia-python-ai-service",
  "gemini_configured": true
}
```

### POST /evaluate

Avalia uma redação do ENEM.

**Request Body:**
```json
{
  "content": "Texto da redação aqui...",
  "theme": "Tema da redação"
}
```

**Response:**
```json
{
  "totalScore": 740,
  "scores": {
    "c1": 150,
    "c2": 180,
    "c3": 160,
    "c4": 140,
    "c5": 110
  },
  "feedbacks": {
    "c1": "Feedback detalhado...",
    "c2": "Feedback detalhado...",
    "c3": "Feedback detalhado...",
    "c4": "Feedback detalhado...",
    "c5": "Feedback detalhado..."
  },
  "strongPoints": ["Ponto forte 1", "Ponto forte 2"],
  "improvements": ["Melhoria 1", "Melhoria 2"],
  "rewriteSuggestion": "Sugestão de reescrita..."
}
```

## Integração com Backend Node.js

O backend Node.js pode usar este serviço Python configurando a variável de ambiente:

```env
PYTHON_AI_SERVICE_URL=http://localhost:8000
```

O serviço Node.js tentará usar o Python primeiro, e se não estiver disponível, usará a integração direta com Gemini.

## Documentação Interativa

FastAPI fornece documentação automática:

- **Swagger UI**: http://localhost:8000/docs
- **ReDoc**: http://localhost:8000/redoc

## Logs

Os logs são exibidos no console. Para produção, configure um sistema de logs adequado.

## Troubleshooting

### Erro: GEMINI_API_KEY not configured
- Verifique se o arquivo `.env` existe e contém a chave correta
- Certifique-se de que o ambiente virtual está ativado

### Erro: Connection refused
- Verifique se o serviço Python está rodando
- Verifique a porta configurada (padrão: 8000)

### Erro: Timeout
- A avaliação pode levar até 60 segundos
- Verifique sua conexão com a internet
- Verifique se a chave da API do Gemini está válida

