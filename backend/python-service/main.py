"""
Serviço Python/FastAPI para avaliação de redações usando Google Gemini AI
Este serviço oferece melhor integração com a API do Gemini
"""
import os
import json
import re
from typing import Optional, List, Dict, Any
from fastapi import FastAPI, HTTPException
from fastapi.middleware.cors import CORSMiddleware
from pydantic import BaseModel, Field, field_validator
from dotenv import load_dotenv
import google.generativeai as genai
import logging

# Carregar variáveis de ambiente
load_dotenv()

# Configurar logging
logging.basicConfig(
    level=logging.INFO,
    format='%(asctime)s - %(name)s - %(levelname)s - %(message)s'
)
logger = logging.getLogger(__name__)

# Configurar Gemini
GEMINI_API_KEY = os.getenv("GEMINI_API_KEY")
GEMINI_MODEL = os.getenv("GEMINI_MODEL", "gemini-pro")

if GEMINI_API_KEY:
    genai.configure(api_key=GEMINI_API_KEY)
    logger.info(f"✅ Google Gemini AI configured with model: {GEMINI_MODEL}")
else:
    logger.warning(
        "⚠️ GEMINI_API_KEY not configured. AI evaluation will not work.")

app = FastAPI(
    title="RedaIA - Serviço de Avaliação de Redações",
    description="API para avaliação de redações do ENEM usando IA",
    version="1.0.0"
)

# CORS
app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],  # Em produção, configurar origens específicas
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)


# Modelos Pydantic
class EssayEvaluationRequest(BaseModel):
    content: str = Field(..., min_length=100, max_length=10000,
                         description="Conteúdo da redação")
    theme: str = Field(..., min_length=5, max_length=200,
                       description="Tema da redação")


class CompetenceScore(BaseModel):
    c1: int = Field(..., ge=0, le=200, description="C1 - Domínio da escrita")
    c2: int = Field(..., ge=0, le=200, description="C2 - Compreensão")
    c3: int = Field(..., ge=0, le=200, description="C3 - Argumentação")
    c4: int = Field(..., ge=0, le=200, description="C4 - Coesão")
    c5: int = Field(..., ge=0, le=200, description="C5 - Proposta")


class CompetenceFeedback(BaseModel):
    c1: str
    c2: str
    c3: str
    c4: str
    c5: str


class EssayEvaluationResponse(BaseModel):
    totalScore: int = Field(..., ge=0, le=1000)
    scores: CompetenceScore
    feedbacks: CompetenceFeedback
    strongPoints: List[str]
    improvements: List[str]
    rewriteSuggestion: Optional[str] = None


# Health check
@app.get("/health")
async def health_check():
    """Endpoint de health check"""
    return {
        "status": "healthy",
        "service": "redaia-python-ai-service",
        "gemini_configured": GEMINI_API_KEY is not None
    }


@app.post("/evaluate", response_model=EssayEvaluationResponse)
async def evaluate_essay(request: EssayEvaluationRequest):
    """
    Avalia uma redação do ENEM usando Google Gemini AI

    Retorna avaliação detalhada seguindo os critérios oficiais do ENEM
    """
    if not GEMINI_API_KEY:
        raise HTTPException(
            status_code=503,
            detail="Serviço de IA não configurado. Configure GEMINI_API_KEY no arquivo .env"
        )

    try:
        # Construir prompt de avaliação
        prompt = build_evaluation_prompt(request.content, request.theme)

        logger.info(f"Evaluating essay with theme: {request.theme}")
        logger.debug(f"Essay length: {len(request.content)} characters")

        # Gerar avaliação usando Gemini
        model = genai.GenerativeModel(GEMINI_MODEL)

        # Configurações de geração
        generation_config = {
            "temperature": 0.3,  # Mais determinístico para avaliação
            "top_p": 0.95,
            "top_k": 40,
            "max_output_tokens": 4096,
        }

        response = model.generate_content(
            prompt,
            generation_config=generation_config
        )

        evaluation_text = response.text

        if not evaluation_text or evaluation_text.strip() == "":
            raise HTTPException(
                status_code=500,
                detail="Resposta vazia da IA. Tente novamente."
            )

        # Parse da resposta
        evaluation = parse_ai_response(evaluation_text)

        logger.info(
            f"Essay evaluated successfully. Total score: {evaluation['totalScore']}/1000")

        return EssayEvaluationResponse(**evaluation)

    except HTTPException:
        raise
    except Exception as e:
        logger.error(f"Error evaluating essay: {str(e)}", exc_info=True)
        raise HTTPException(
            status_code=500,
            detail=f"Erro ao avaliar redação: {str(e)}"
        )


def build_evaluation_prompt(content: str, theme: str) -> str:
    """Constrói o prompt para avaliação da redação"""
    return f"""Você é um corretor especializado em redações do ENEM. Avalie a seguinte redação seguindo rigorosamente os critérios oficiais do ENEM.

TEMA DA REDAÇÃO: {theme}

REDAÇÃO DO ALUNO:
{content}

---

INSTRUÇÕES PARA AVALIAÇÃO:

Avalie a redação considerando as 5 competências do ENEM:

C1 - Domínio da escrita formal (0-200 pontos):
- Adequação à norma padrão da língua portuguesa
- Ausência ou presença de desvios gramaticais
- Uso correto da ortografia

C2 - Compreensão da proposta (0-200 pontos):
- Compreensão do tema proposto
- Não fuga ao tema
- Exploração dos textos motivadores

C3 - Argumentação (0-200 pontos):
- Seleção, organização e interpretação de informações
- Argumentos bem fundamentados
- Repertório sociocultural produtivo

C4 - Coesão textual (0-200 pontos):
- Uso adequado de conectivos
- Articulação entre parágrafos
- Progressão textual coerente

C5 - Proposta de intervenção (0-200 pontos):
- Presença de proposta de intervenção
- Detalhamento da proposta
- Respeito aos direitos humanos

FORMATO DE RESPOSTA (JSON):

{{
  "totalScore": 0-1000,
  "scores": {{
    "c1": 0-200,
    "c2": 0-200,
    "c3": 0-200,
    "c4": 0-200,
    "c5": 0-200
  }},
  "feedbacks": {{
    "c1": "Feedback detalhado sobre domínio da escrita formal...",
    "c2": "Feedback detalhado sobre compreensão da proposta...",
    "c3": "Feedback detalhado sobre argumentação...",
    "c4": "Feedback detalhado sobre coesão textual...",
    "c5": "Feedback detalhado sobre proposta de intervenção..."
  }},
  "strongPoints": [
    "Ponto forte 1",
    "Ponto forte 2",
    "Ponto forte 3"
  ],
  "improvements": [
    "Melhoria sugerida 1",
    "Melhoria sugerida 2",
    "Melhoria sugerida 3"
  ],
  "rewriteSuggestion": "Sugestão de reescrita de um parágrafo específico que precisa melhorar (opcional)"
}}

IMPORTANTE:
- Seja objetivo e construtivo nos feedbacks
- Identifique erros específicos quando existirem
- Sugira melhorias práticas e acionáveis
- A nota deve ser justa e refletir o desempenho real
- Retorne APENAS o JSON, sem texto adicional antes ou depois
- Certifique-se de que a soma das notas (C1+C2+C3+C4+C5) esteja próxima do totalScore"""


def parse_ai_response(text: str) -> Dict[str, Any]:
    """Faz o parse da resposta da IA para extrair os dados estruturados"""
    try:
        # Remove markdown code blocks se existirem
        json_text = text.strip()
        json_text = re.sub(r'```json\n?', '', json_text)
        json_text = re.sub(r'```\n?', '', json_text)
        json_text = json_text.strip()

        # Tenta encontrar o JSON na resposta
        json_match = re.search(r'\{[\s\S]*\}', json_text)
        if json_match:
            json_text = json_match.group(0)

        parsed = json.loads(json_text)

        # Validação básica
        if not parsed.get("totalScore") or not parsed.get("scores") or not parsed.get("feedbacks"):
            raise ValueError("Resposta da IA em formato inválido")

        scores = parsed.get("scores", {})

        # Garantir que todas as notas estão no range correto
        c1 = max(0, min(200, scores.get("c1", 0)))
        c2 = max(0, min(200, scores.get("c2", 0)))
        c3 = max(0, min(200, scores.get("c3", 0)))
        c4 = max(0, min(200, scores.get("c4", 0)))
        c5 = max(0, min(200, scores.get("c5", 0)))

        sum_scores = c1 + c2 + c3 + c4 + c5
        total_score = parsed.get("totalScore", sum_scores)

        # Garantir que totalScore está no range correto e próximo da soma
        total_score = max(0, min(1000, total_score))

        # Se a diferença for muito grande, usar a soma
        if abs(total_score - sum_scores) > 50:
            total_score = sum_scores

        feedbacks = parsed.get("feedbacks", {})

        return {
            "totalScore": int(total_score),
            "scores": {
                "c1": int(c1),
                "c2": int(c2),
                "c3": int(c3),
                "c4": int(c4),
                "c5": int(c5)
            },
            "feedbacks": {
                "c1": feedbacks.get("c1", "Sem feedback disponível para C1."),
                "c2": feedbacks.get("c2", "Sem feedback disponível para C2."),
                "c3": feedbacks.get("c3", "Sem feedback disponível para C3."),
                "c4": feedbacks.get("c4", "Sem feedback disponível para C4."),
                "c5": feedbacks.get("c5", "Sem feedback disponível para C5.")
            },
            "strongPoints": parsed.get("strongPoints", []) if isinstance(parsed.get("strongPoints"), list) else [],
            "improvements": parsed.get("improvements", []) if isinstance(parsed.get("improvements"), list) else [],
            "rewriteSuggestion": parsed.get("rewriteSuggestion") if parsed.get("rewriteSuggestion") else None
        }

    except json.JSONDecodeError as e:
        logger.error(f"Error parsing JSON response: {e}")
        logger.error(f"Raw response: {text[:500]}")
        raise ValueError(f"Erro ao fazer parse da resposta JSON: {str(e)}")
    except Exception as e:
        logger.error(f"Error parsing AI response: {e}")
        logger.error(f"Raw response: {text[:500]}")
        raise ValueError(f"Erro ao processar resposta da IA: {str(e)}")


if __name__ == "__main__":
    import uvicorn
    port = int(os.getenv("PYTHON_SERVICE_PORT", "8000"))
    uvicorn.run(app, host="0.0.0.0", port=port)
