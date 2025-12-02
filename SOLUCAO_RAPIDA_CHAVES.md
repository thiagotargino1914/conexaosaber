# 🔒 Solução Rápida: Remover Chaves Secretas

## ⚠️ Problema

GitHub bloqueou porque encontrou chaves secretas nos arquivos.

## ✅ Solução Rápida

### **PASSO 1: Executar Script**

No terminal, na pasta do projeto:

```bash
python remover_chaves.py
```

Se não tiver Python, faça manualmente (PASSO 2).

### **PASSO 2: Se não tiver Python, fazer manualmente**

Substitua em TODOS os arquivos `.md`, `.txt`, `.bat`, `.ps1`:

**De:**
```
gsk_SUA_CHAVE_GROQ_AQUI
```

**Para:**
```
gsk_SUA_CHAVE_GROQ_AQUI
```

Ou simplesmente **DELETE** os arquivos que contêm a chave:
- `backend/ADICIONAR_CHAVES*.ps1`
- `backend/ADICIONAR_CHAVES*.bat`
- `backend/ADICIONAR_CHAVES*.txt`
- `backend/CHAVES*.txt`
- `backend/GROQ_API_KEY.txt`

Esses arquivos já estão no `.gitignore` agora!

### **PASSO 3: Fazer Novo Commit**

```bash
git add .
git commit -m "Remover chaves secretas dos arquivos"
```

### **PASSO 4: Enviar para GitHub**

```bash
git push -u origin main --force
```

---

## 🎯 Solução Mais Simples: Deletar Arquivos com Chaves

Você pode simplesmente deletar os arquivos que contêm chaves:

```bash
del backend\ADICIONAR_CHAVES*.ps1
del backend\ADICIONAR_CHAVES*.bat  
del backend\ADICIONAR_CHAVES*.txt
del backend\CHAVES*.txt
del backend\GROQ_API_KEY.txt
del backend\COPIAR*.txt
del CHAVE_CONFIGURADA.txt
```

Depois:
```bash
git add .
git commit -m "Remover arquivos com chaves secretas"
git push -u origin main --force
```

---

**Essa é a forma mais rápida!** ✅

