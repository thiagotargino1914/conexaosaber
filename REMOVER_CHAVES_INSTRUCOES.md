# 🔒 Remover Chaves Secretas do Código

## ⚠️ Problema

O GitHub bloqueou o push porque encontrou chaves secretas de API nos arquivos de documentação.

## ✅ Solução

Você precisa substituir todas as chaves secretas por placeholders antes de enviar para o GitHub.

### **Opção 1: Executar Script Python (Recomendado)**

Execute no terminal:

```bash
cd "C:\Users\Não Dou a Senha\Downloads\Redmax-main\Redmax-main"
python remover_chaves.py
```

Isso vai substituir todas as chaves por `gsk_SUA_CHAVE_GROQ_AQUI`.

### **Opção 2: Fazer Manualmente**

Substitua todas as ocorrências de:
```
gsk_SUA_CHAVE_GROQ_AQUI
```

Por:
```
gsk_SUA_CHAVE_GROQ_AQUI
```

## 📝 Arquivos que Precisam ser Corrigidos

Os arquivos principais já foram corrigidos:
- ✅ `ADICIONAR_CHAVE_GROQ.md`
- ✅ `CONFIGURACAO_FINAL_GROQ.md`
- ✅ `USAR_APENAS_GROQ.md`

Mas ainda há muitos outros arquivos. Execute o script Python para corrigir todos de uma vez.

## 🚀 Depois de Remover as Chaves

1. Execute o script ou faça manualmente
2. Faça novo commit:

```bash
git add .
git commit -m "Remover chaves secretas dos arquivos de documentação"
```

3. Envie novamente:

```bash
git push -u origin main --force
```

## ⚠️ IMPORTANTE

**NUNCA** envie chaves secretas para o GitHub! Elas devem ficar apenas no arquivo `.env` local, que já está no `.gitignore`.

