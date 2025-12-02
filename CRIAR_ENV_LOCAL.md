# 📝 Como Criar o Arquivo .env.local

## ✅ Arquivo Criado Automaticamente

Criei um arquivo de exemplo: `env.local.example`

Agora você tem **2 opções**:

---

## Opção 1: Criar Manualmente (Mais Rápido)

1. **No Windows Explorer**, navegue até a pasta:
   ```
   C:\Users\Não Dou a Senha\Downloads\Redmax-main\Redmax-main
   ```

2. **Clique com botão direito** → **Novo** → **Documento de texto**

3. **Renomeie o arquivo** para: `.env.local` (incluindo o ponto no início)

4. **Abra o arquivo** e cole este conteúdo:
   ```
   NEXT_PUBLIC_API_URL=http://localhost:3333
   ```

5. **Salve** o arquivo

---

## Opção 2: Via Terminal/CMD

Abra o CMD ou PowerShell na pasta do projeto e execute:

```cmd
cd "C:\Users\Não Dou a Senha\Downloads\Redmax-main\Redmax-main"
echo NEXT_PUBLIC_API_URL=http://localhost:3333 > .env.local
```

---

## Opção 3: Copiar do Arquivo de Exemplo

1. **Copie o arquivo** `env.local.example`
2. **Renomeie** para `.env.local` (remova o `.example`)

---

## ✅ Verificar se Funcionou

1. O arquivo deve estar na raiz do projeto (mesmo nível do `package.json`)
2. O nome deve ser exatamente: `.env.local` (com ponto no início)
3. O conteúdo deve ser:
   ```
   NEXT_PUBLIC_API_URL=http://localhost:3333
   ```

---

## 🔄 Após Criar o Arquivo

1. **Reinicie o servidor frontend** (se estiver rodando):
   - Pare o servidor (Ctrl+C)
   - Inicie novamente: `npm run dev`

2. **Pronto!** O frontend agora vai usar a URL da API correta.

---

**Escolha a opção que preferir e me avise se funcionou!** 😊

