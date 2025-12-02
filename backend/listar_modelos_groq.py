import requests
import os
import json

# Ler a chave da API do arquivo .env
try:
    from dotenv import load_dotenv
    load_dotenv()
except ImportError:
    print("⚠️ python-dotenv não instalado. Use a variável de ambiente GROQ_API_KEY diretamente.")

api_key = os.environ.get("GROQ_API_KEY")

if not api_key:
    print("❌ Erro: GROQ_API_KEY não encontrada!")
    print("Configure a chave no arquivo .env ou como variável de ambiente.")
    exit(1)

url = "https://api.groq.com/openai/v1/models"

headers = {
    "Authorization": f"Bearer {api_key}",
    "Content-Type": "application/json"
}

print("🔍 Buscando modelos disponíveis no Groq...\n")

try:
    response = requests.get(url, headers=headers, timeout=10)
    
    if response.status_code == 200:
        data = response.json()
        
        if 'data' in data and len(data['data']) > 0:
            print("✅ Modelos disponíveis:\n")
            print("-" * 80)
            
            # Listar todos os modelos
            for model in data['data']:
                model_id = model.get('id', 'N/A')
                # Mostrar apenas modelos que parecem ser úteis (não listar todos os detalhes)
                print(f"📌 {model_id}")
            
            print("-" * 80)
            
            # Recomendar modelos específicos
            print("\n💡 Recomendações:")
            print("   Modelos recomendados para uso geral:")
            
            # Buscar modelos específicos que são comumente usados
            recommended = []
            for model in data['data']:
                model_id = model.get('id', '')
                if 'llama-3' in model_id.lower() and '70b' in model_id.lower():
                    recommended.append(model_id)
                elif 'mixtral' in model_id.lower():
                    recommended.append(model_id)
            
            if recommended:
                for rec in recommended[:5]:  # Mostrar até 5 recomendados
                    print(f"   ✅ {rec}")
            else:
                # Se não encontrar específicos, mostrar os primeiros
                for model in data['data'][:5]:
                    print(f"   ✅ {model.get('id', 'N/A')}")
            
            print("\n💾 Copie um dos modelos acima e atualize no arquivo .env:")
            print("   GROQ_MODEL=nome-do-modelo-aqui")
            
        else:
            print("❌ Nenhum modelo encontrado na resposta.")
            print(f"Resposta completa: {json.dumps(data, indent=2)}")
    else:
        print(f"❌ Erro ao buscar modelos: Status {response.status_code}")
        print(f"Resposta: {response.text}")
        
except requests.exceptions.RequestException as e:
    print(f"❌ Erro de conexão: {e}")
except Exception as e:
    print(f"❌ Erro: {e}")

