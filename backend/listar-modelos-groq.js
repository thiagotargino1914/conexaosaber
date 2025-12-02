const axios = require('axios')
require('dotenv').config()

const apiKey = process.env.GROQ_API_KEY

if (!apiKey) {
  console.error('❌ Erro: GROQ_API_KEY não encontrada no arquivo .env!')
  process.exit(1)
}

const url = 'https://api.groq.com/openai/v1/models'

const headers = {
  'Authorization': `Bearer ${apiKey}`,
  'Content-Type': 'application/json'
}

console.log('🔍 Buscando modelos disponíveis no Groq...\n')

axios.get(url, { headers, timeout: 10000 })
  .then(response => {
    if (response.data && response.data.data && response.data.data.length > 0) {
      console.log('✅ Modelos disponíveis:\n')
      console.log('='.repeat(80))
      
      const models = response.data.data
      
      // Listar todos os modelos
      models.forEach(model => {
        console.log(`📌 ${model.id}`)
      })
      
      console.log('='.repeat(80))
      
      // Recomendar modelos específicos
      console.log('\n💡 Modelos recomendados para avaliação de redação:')
      console.log('-'.repeat(80))
      
      // Buscar modelos Llama 3 ou similares
      const recommended = models.filter(model => {
        const id = model.id.toLowerCase()
        return (
          id.includes('llama-3') ||
          id.includes('mixtral') ||
          id.includes('gemma')
        )
      })
      
      if (recommended.length > 0) {
        recommended.slice(0, 10).forEach(model => {
          console.log(`   ✅ ${model.id}`)
        })
        
        // Sugerir o primeiro modelo recomendado
        const bestModel = recommended[0].id
        console.log('\n' + '='.repeat(80))
        console.log(`\n🎯 Modelo recomendado: ${bestModel}`)
        console.log('\n📝 Atualize o arquivo backend/.env com:')
        console.log(`   GROQ_MODEL=${bestModel}`)
      } else {
        // Se não encontrar específicos, mostrar os primeiros
        console.log('   Modelos disponíveis:')
        models.slice(0, 10).forEach(model => {
          console.log(`   ✅ ${model.id}`)
        })
        
        const firstModel = models[0].id
        console.log('\n' + '='.repeat(80))
        console.log(`\n🎯 Usando primeiro modelo: ${firstModel}`)
        console.log('\n📝 Atualize o arquivo backend/.env com:')
        console.log(`   GROQ_MODEL=${firstModel}`)
      }
      
    } else {
      console.error('❌ Nenhum modelo encontrado na resposta.')
      console.log('Resposta completa:', JSON.stringify(response.data, null, 2))
    }
  })
  .catch(error => {
    if (error.response) {
      console.error(`❌ Erro ${error.response.status}: ${error.response.statusText}`)
      if (error.response.data) {
        console.error('Detalhes:', JSON.stringify(error.response.data, null, 2))
      }
    } else if (error.request) {
      console.error('❌ Erro de conexão: Não foi possível conectar à API do Groq')
    } else {
      console.error('❌ Erro:', error.message)
    }
    process.exit(1)
  })

