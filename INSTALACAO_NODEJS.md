# 🔧 Como Instalar Node.js e npm

## ❌ Problema Encontrado

Você recebeu o erro: `'npm' não é reconhecido como um comando interno ou externo`

Isso significa que o **Node.js** não está instalado no seu computador, ou não está no PATH do sistema.

---

## ✅ Solução: Instalar Node.js

### Opção 1: Instalação pelo Site Oficial (Recomendado)

1. **Acesse o site oficial:**
   - Vá para: https://nodejs.org/
   - Ou diretamente: https://nodejs.org/en/download/

2. **Baixe a versão LTS (Long Term Support):**
   - Clique em "Download Node.js (LTS)" - geralmente a versão 20.x ou 18.x
   - Escolha o instalador para Windows (.msi)

3. **Execute o instalador:**
   - Dê duplo clique no arquivo baixado
   - Siga o assistente de instalação
   - ✅ **IMPORTANTE:** Deixe marcada a opção "Add to PATH" (adicionar ao PATH)
   - Clique em "Next" e depois "Install"

4. **Reinicie o terminal/CMD:**
   - Feche todas as janelas do CMD/PowerShell
   - Abra uma nova janela

5. **Verifique a instalação:**
   ```bash
   node --version
   npm --version
   ```
   
   Você deve ver algo como:
   ```
   v20.10.0
   10.2.3
   ```

### Opção 2: Instalação via Chocolatey (se você usa)

Se você tem o Chocolatey instalado:

```powershell
choco install nodejs-lts
```

### Opção 3: Instalação via Winget (Windows 10/11)

```powershell
winget install OpenJS.NodeJS.LTS
```

---

## 🔍 Verificar Instalação

Após instalar, execute estes comandos para verificar:

```bash
node --version
npm --version
```

Ambos devem retornar números de versão.

---

## 📝 Configurar o PATH Manualmente (se necessário)

Se você instalou o Node.js mas ainda dá erro:

1. **Encontre onde o Node.js foi instalado:**
   - Geralmente em: `C:\Program Files\nodejs\`
   - Ou em: `C:\Users\SEU_USUARIO\AppData\Roaming\npm`

2. **Adicionar ao PATH:**
   - Pressione `Win + X` e escolha "Sistema"
   - Clique em "Configurações avançadas do sistema"
   - Clique em "Variáveis de Ambiente"
   - Em "Variáveis do sistema", encontre "Path" e clique em "Editar"
   - Clique em "Novo" e adicione: `C:\Program Files\nodejs\`
   - Clique em "OK" em todas as janelas
   - **Reinicie o terminal**

---

## ✅ Após Instalar

Depois de instalar o Node.js, você poderá:

1. **Instalar dependências do backend:**
   ```bash
   cd backend
   npm install
   ```

2. **Executar o servidor:**
   ```bash
   npm run dev
   ```

---

## 🆘 Precisa de Ajuda?

Se ainda tiver problemas:

1. Verifique se instalou a versão LTS do Node.js
2. Certifique-se de ter marcado "Add to PATH" durante a instalação
3. Reinicie completamente o terminal/CMD após instalar
4. Tente fechar e abrir novamente o VS Code ou editor que está usando

---

## 📦 Versão Recomendada

- **Node.js:** versão 18.x ou superior (LTS)
- **npm:** vem junto com o Node.js (geralmente 9.x ou superior)

---

## 🎯 Próximos Passos

Após instalar o Node.js:

1. ✅ Instale as dependências: `cd backend && npm install`
2. ✅ Configure o banco de dados PostgreSQL
3. ✅ Execute as migrations: `npm run prisma:migrate`
4. ✅ Inicie o servidor: `npm run dev`

---

**Link direto para download:** https://nodejs.org/en/download/


