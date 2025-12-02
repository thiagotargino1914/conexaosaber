# 🧪 Como Testar a API

## 🌐 URLs para Testar no Navegador

### 1. Health Check
```
http://localhost:3333/health
```

**Resposta esperada:**
```json
{
  "success": true,
  "message": "API is running"
}
```

---

### 2. Buscar Tema Aleatório
```
http://localhost:3333/api/themes/random
```

**Resposta esperada:**
```json
{
  "id": "clxxx...",
  "title": "Desafios para o combate à violência contra a mulher no Brasil",
  "description": "Elabore uma proposta de intervenção...",
  "category": "Direitos Humanos",
  "year": 2024,
  "isActive": true,
  "createdAt": "2025-12-01T18:21:42.000Z",
  "updatedAt": "2025-12-01T18:21:42.000Z"
}
```

---

### 3. Listar Todos os Temas
```
http://localhost:3333/api/themes
```

---

## 📝 Testar com Postman ou cURL

### Registrar Usuário
```bash
curl -X POST http://localhost:3333/api/auth/register \
  -H "Content-Type: application/json" \
  -d '{
    "name": "Teste",
    "email": "teste@exemplo.com",
    "password": "senha123",
    "confirmPassword": "senha123"
  }'
```

### Fazer Login
```bash
curl -X POST http://localhost:3333/api/auth/login \
  -H "Content-Type: application/json" \
  -d '{
    "email": "teste@exemplo.com",
    "password": "senha123"
  }'
```

---

## ✅ Status

**Servidor rodando em:** http://localhost:3333  
**20 temas** carregados no banco  
**Pronto para receber requisições!** 🎉

