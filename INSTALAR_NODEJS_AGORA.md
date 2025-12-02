# 🚀 INSTALAÇÃO RÁPIDA DO NODE.JS

## ❌ Problema Identificado

O Node.js **não está instalado** no seu computador. Por isso o comando `npm` não funciona.

## ✅ SOLUÇÃO RÁPIDA (5 minutos)

### Passo 1: Baixar Node.js

1. **Abra seu navegador e acesse:**
   ```
   https://nodejs.org/
   ```

2. **Baixe a versão LTS (Long Term Support):**
   - Clique no botão verde grande "LTS" 
   - Isso vai baixar o instalador para Windows (.msi)
   - A versão LTS atual é geralmente a 20.x ou 18.x

### Passo 2: Instalar

1. **Localize o arquivo baixado** (geralmente na pasta Downloads)
   - Nome do arquivo: algo como `node-v20.x.x-x64.msi`

2. **Dê duplo clique** para executar

3. **Siga o assistente:**
   - Clique em "Next" (Avançar)
   - Aceite os termos (I accept...)
   - ✅ **IMPORTANTE:** Deixe marcada a opção "Automatically install the necessary tools"
   - Clique em "Next" várias vezes
   - Clique em "Install"
   - Aguarde a instalação terminar
   - Clique em "Finish"

### Passo 3: Reiniciar o Terminal

**MUITO IMPORTANTE:**
- Feche TODAS as janelas do CMD/PowerShell que você tem aberta
- Feche o VS Code ou editor que está usando (se estiver usando)
- Abra uma NOVA janela do CMD ou PowerShell
- Ou reinicie o VS Code/editor

### Passo 4: Verificar

Abra uma NOVA janela do CMD e digite:

```bash
node --version
npm --version
```

Se aparecer algo como:
```
v20.10.0
10.2.3
```

✅ **Sucesso!** O Node.js está instalado!

---

## 📝 Depois de Instalar - Próximos Passos

Agora você pode continuar com o backend:

```bash
# 1. Ir para a pasta do backend
cd "C:\Users\Não Dou a Senha\Downloads\Redmax-main\Redmax-main\backend"

# 2. Instalar as dependências
npm install

# 3. Executar o servidor
npm run dev
```

---

## 🆘 Problemas Comuns

### "Ainda dá erro depois de instalar"

1. **Reinicie completamente o terminal/CMD**
2. **Reinicie o computador** (às vezes ajuda)
3. Verifique se marcou "Add to PATH" durante a instalação

### "Não encontrei onde baixar"

Link direto: https://nodejs.org/en/download/

Escolha: **Windows Installer (.msi)** - versão 64-bit

### "Qual versão baixar?"

**Sempre escolha a versão LTS (Long Term Support)!**
- É a versão mais estável
- Geralmente tem o botão verde grande no site

---

## 📦 O que é Node.js?

- **Node.js:** É o ambiente que executa JavaScript no servidor
- **npm:** É o gerenciador de pacotes (vem junto com Node.js)
- Ambos são necessários para rodar o backend

---

## ✅ Checklist

- [ ] Baixar Node.js do site oficial
- [ ] Instalar o .msi
- [ ] Fechar todos os terminais/editores
- [ ] Abrir novo terminal
- [ ] Testar: `node --version`
- [ ] Testar: `npm --version`
- [ ] Ir para pasta backend: `cd backend`
- [ ] Instalar dependências: `npm install`
- [ ] Executar: `npm run dev`

---

**🔗 Link para download:** https://nodejs.org/

**⏱️ Tempo estimado:** 5-10 minutos

**💡 Dica:** Deixe o instalador marcar todas as opções padrão (são as corretas!)


