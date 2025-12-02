# Linguagens e Tecnologias Utilizadas - RedaIA

## 📝 Resumo Executivo

O projeto RedaIA utiliza múltiplas linguagens e tecnologias para criar uma solução completa e robusta:

- **Frontend:** TypeScript/JavaScript (Next.js/React)
- **Backend Principal:** TypeScript/JavaScript (Node.js/Express)
- **Serviço de IA:** Python (FastAPI)
- **Banco de Dados:** PostgreSQL com Prisma ORM
- **Schema do Banco:** Prisma Schema Language

## 🎨 Frontend

### Linguagens
- **TypeScript** - Linguagem principal
- **JavaScript** - Compatibilidade e transpilação

### Frameworks e Bibliotecas
- **Next.js 14** - Framework React com App Router
- **React 18** - Biblioteca de interface
- **Tailwind CSS** - Framework de estilização
- **Lucide React** - Biblioteca de ícones

## 🖥️ Backend Principal

### Linguagens
- **TypeScript** - Linguagem principal (todos os arquivos `.ts`)
- **JavaScript** - Runtime (compilado a partir do TypeScript)

### Runtime e Framework
- **Node.js** (>=18) - Runtime JavaScript server-side
- **Express.js** - Framework web para APIs REST

### Bibliotecas e Ferramentas
- **Prisma ORM** - ORM para gerenciamento de banco de dados
- **JWT** (jsonwebtoken) - Autenticação e autorização
- **bcrypt** - Hash de senhas
- **Zod** - Validação de schemas e tipos
- **Winston** - Sistema de logs estruturados
- **Nodemailer** - Envio de e-mails
- **Axios** - Cliente HTTP para comunicação com serviços externos
- **Helmet** - Segurança HTTP
- **Express Rate Limit** - Controle de taxa de requisições

### Schema do Banco de Dados
- **Prisma Schema Language** - Linguagem declarativa para definir modelos

**Arquivo:** `backend/prisma/schema.prisma`

Exemplo:
```prisma
model User {
  id            String    @id @default(cuid())
  name          String
  email         String    @unique
  // ...
}
```

## 🤖 Serviço de Avaliação por IA

### Linguagens
- **Python 3.10+** - Linguagem principal do serviço de IA

### Framework e Bibliotecas
- **FastAPI** - Framework web moderno, rápido e assíncrono
- **Uvicorn** - Servidor ASGI para FastAPI
- **Pydantic** - Validação de dados e modelos
- **Google Generative AI** - SDK oficial para integração com Gemini
- **Python-dotenv** - Gerenciamento de variáveis de ambiente

### Motivação para Python
1. **Melhor Integração:** A biblioteca Python do Google oferece recursos mais avançados
2. **Performance:** FastAPI é extremamente eficiente para APIs
3. **Type Safety:** Pydantic oferece validação robusta
4. **Escalabilidade:** Pode ser escalado independentemente do backend principal

**Localização:** `backend/python-service/`

## 🗄️ Banco de Dados

### Linguagem de Consulta
- **SQL** - Linguagem de consulta (usado indiretamente via Prisma)

### Sistema de Gerenciamento
- **PostgreSQL** (>=14) - Banco de dados relacional

### ORM e Migrations
- **Prisma Client** - Cliente TypeScript para acesso ao banco
- **Prisma Migrate** - Sistema de migrations

## 🔧 Ferramentas de Desenvolvimento

### Controle de Versão
- **Git** - Sistema de controle de versão
- **GitHub** - Repositório remoto

### Testes
- **Jest** - Framework de testes para JavaScript/TypeScript
- **Supertest** - Testes de integração de APIs
- **ts-jest** - Preset TypeScript para Jest

### Qualidade de Código
- **ESLint** - Linter para JavaScript/TypeScript
- **TypeScript Compiler** - Compilação e verificação de tipos

### Build e Deploy
- **TypeScript Compiler (tsc)** - Compilação para produção
- **tsx** - Execução TypeScript em desenvolvimento

## 📊 Distribuição de Linguagens

### Por Volume de Código
1. **TypeScript** (~70%) - Frontend e Backend principal
2. **JavaScript** (~15%) - Compilado e runtime
3. **Python** (~10%) - Serviço de IA
4. **Prisma Schema** (~3%) - Definição de modelos
5. **SQL** (~2%) - Queries e migrations

### Por Responsabilidade
- **Frontend:** TypeScript/JavaScript (Next.js)
- **Backend API:** TypeScript/JavaScript (Express)
- **Avaliação por IA:** Python (FastAPI)
- **Banco de Dados:** PostgreSQL (SQL) + Prisma (TypeScript)

## 🔄 Fluxo de Comunicação

```
┌─────────────┐
│  Frontend   │ TypeScript/React (Next.js)
│ (Next.js)   │
└──────┬──────┘
       │ HTTP/REST
       │
┌──────▼──────────┐
│ Backend Node.js │ TypeScript/Express
│   (Express)     │
└──────┬──────────┘
       │
       ├─────────────────┐
       │                 │
┌──────▼──────┐  ┌──────▼────────┐
│ PostgreSQL  │  │ Python Service│ Python/FastAPI
│  (SQL)      │  │  (Gemini AI)  │
└─────────────┘  └───────────────┘
```

## 📦 Estrutura de Arquivos por Linguagem

### TypeScript (`.ts`, `.tsx`)
```
backend/src/**/*.ts          # Backend Node.js
app/**/*.tsx                 # Frontend Next.js
components/**/*.tsx          # Componentes React
contexts/**/*.tsx            # Context API
```

### Python (`.py`)
```
backend/python-service/main.py    # Serviço FastAPI
```

### Prisma Schema (`.prisma`)
```
backend/prisma/schema.prisma      # Modelos do banco
```

### SQL (`.sql`)
```
database/schema.sql               # Schema SQL (backup)
```

## 🎯 Vantagens da Arquitetura Multi-Linguagem

1. **Especialização:** Cada linguagem usada onde é mais eficiente
2. **Performance:** Python é melhor para IA, Node.js para APIs rápidas
3. **Escalabilidade:** Serviços podem ser escalados independentemente
4. **Manutenibilidade:** Código mais organizado por responsabilidade
5. **Flexibilidade:** Fácil adicionar novos serviços em diferentes linguagens

## 📚 Recursos de Aprendizado

- [TypeScript Documentation](https://www.typescriptlang.org/docs/)
- [Next.js Documentation](https://nextjs.org/docs)
- [FastAPI Documentation](https://fastapi.tiangolo.com/)
- [Prisma Documentation](https://www.prisma.io/docs)
- [Node.js Documentation](https://nodejs.org/docs/)

## ✅ Requisitos do Projeto Atendidos

✅ **Backend em múltiplas linguagens:** Node.js (TypeScript) + Python  
✅ **Framework moderno:** Express.js + FastAPI  
✅ **Banco de dados:** PostgreSQL com ORM (Prisma)  
✅ **Integração com IA:** Google Gemini via Python  
✅ **API REST completa:** Endpoints documentados  
✅ **Type Safety:** TypeScript + Pydantic  

