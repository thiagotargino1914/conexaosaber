import axios, { AxiosInstance } from 'axios'
import logger from '../utils/logger'

/**
 * Cliente para o serviço Python/FastAPI de avaliação de redações
 */
export class PythonAIService {
  private client: AxiosInstance | null = null
  private baseURL: string

  constructor() {
    // URL do serviço Python (pode ser configurada via env)
    this.baseURL = process.env.PYTHON_AI_SERVICE_URL || 'http://localhost:8000'
    
    // Criar cliente HTTP
    this.client = axios.create({
      baseURL: this.baseURL,
      timeout: 90000, // 90 segundos de timeout
      headers: {
        'Content-Type': 'application/json'
      }
    })
  }

  /**
   * Verifica se o serviço Python está disponível
   */
  async isAvailable(): Promise<boolean> {
    try {
      const response = await this.client!.get('/health', { timeout: 5000 })
      return response.status === 200 && response.data.status === 'healthy'
    } catch (error) {
      logger.warn('Python AI service not available:', error instanceof Error ? error.message : 'Unknown error')
      return false
    }
  }

  /**
   * Avalia uma redação usando o serviço Python
   */
  async evaluateEssay(
    content: string,
    theme: string
  ): Promise<{
    totalScore: number
    scores: {
      c1: number
      c2: number
      c3: number
      c4: number
      c5: number
    }
    feedbacks: {
      c1: string
      c2: string
      c3: string
      c4: string
      c5: string
    }
    strongPoints: string[]
    improvements: string[]
    rewriteSuggestion?: string
  }> {
    if (!this.client) {
      throw new Error('Cliente Python AI não inicializado')
    }

    try {
      logger.info(`Sending essay to Python AI service for evaluation...`)
      
      const response = await this.client.post('/evaluate', {
        content: content.trim(),
        theme: theme.trim()
      })

      const data = response.data

      // Validação básica da resposta
      if (!data.totalScore || !data.scores || !data.feedbacks) {
        throw new Error('Resposta inválida do serviço Python')
      }

      logger.info(`Essay evaluated by Python service. Total score: ${data.totalScore}/1000`)
      
      return {
        totalScore: data.totalScore,
        scores: {
          c1: data.scores.c1,
          c2: data.scores.c2,
          c3: data.scores.c3,
          c4: data.scores.c4,
          c5: data.scores.c5
        },
        feedbacks: {
          c1: data.feedbacks.c1,
          c2: data.feedbacks.c2,
          c3: data.feedbacks.c3,
          c4: data.feedbacks.c4,
          c5: data.feedbacks.c5
        },
        strongPoints: Array.isArray(data.strongPoints) ? data.strongPoints : [],
        improvements: Array.isArray(data.improvements) ? data.improvements : [],
        rewriteSuggestion: data.rewriteSuggestion || undefined
      }
    } catch (error: any) {
      if (error.response) {
        // Erro da API
        logger.error('Python AI service error:', {
          status: error.response.status,
          data: error.response.data
        })
        throw new Error(error.response.data?.detail || 'Erro ao avaliar redação no serviço Python')
      } else if (error.request) {
        // Erro de conexão
        logger.error('Python AI service connection error:', error.message)
        throw new Error('Não foi possível conectar ao serviço Python de avaliação')
      } else {
        // Outro erro
        logger.error('Python AI service error:', error.message)
        throw error
      }
    }
  }
}

// Singleton instance
export const pythonAIService = new PythonAIService()

