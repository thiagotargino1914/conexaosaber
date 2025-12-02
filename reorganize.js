const fs = require('fs');
const path = require('path');

const rootDir = __dirname;
const filesToDelete = [];

console.log('🚀 Iniciando reorganização do projeto...\n');

function createDirIfNotExists(dirPath) {
  if (!fs.existsSync(dirPath)) {
    fs.mkdirSync(dirPath, { recursive: true });
    console.log(`✅ Criado diretório: ${dirPath}`);
  }
}

function moveFile(src, dest) {
  if (fs.existsSync(src)) {
    createDirIfNotExists(path.dirname(dest));
    fs.renameSync(src, dest);
    console.log(`📦 Movido: ${src} → ${dest}`);
  }
}

function copyFile(src, dest) {
  if (fs.existsSync(src)) {
    createDirIfNotExists(path.dirname(dest));
    fs.copyFileSync(src, dest);
    console.log(`📋 Copiado: ${src} → ${dest}`);
  }
}

console.log('📁 Criando estrutura de diretórios...');

createDirIfNotExists(path.join(rootDir, 'docs', 'requirements'));
createDirIfNotExists(path.join(rootDir, 'docs', 'architecture'));
createDirIfNotExists(path.join(rootDir, 'docs', 'api'));
createDirIfNotExists(path.join(rootDir, 'frontend', 'web', 'src'));
createDirIfNotExists(path.join(rootDir, 'frontend', 'web', 'public'));
createDirIfNotExists(path.join(rootDir, 'frontend', 'mobile', 'src'));
createDirIfNotExists(path.join(rootDir, 'backend', 'tests'));

console.log('\n📄 Movendo arquivos de documentação...');

moveFile(
  path.join(rootDir, 'documentation', 'requirements.md'),
  path.join(rootDir, 'docs', 'requirements', 'requirements.md')
);

moveFile(
  path.join(rootDir, 'documentation', 'architecture.md'),
  path.join(rootDir, 'docs', 'architecture', 'architecture.md')
);

moveFile(
  path.join(rootDir, 'documentation', 'api.md'),
  path.join(rootDir, 'docs', 'api', 'api_documentation.md')
);

console.log('\n🗑️ Listando arquivos temporários para deletar...');

const tempFiles = [
  'ADAPTACOES_REALIZADAS.md',
  'ADICIONAR_CHAVE_GROQ.md',
  'ALTERACOES_FRONTEND.md',
  'BACKEND_IMPLEMENTATION.md',
  'BUG_AVALIACAO_CORRIGIDO.md',
  'BUGFIXES_AND_IMPROVEMENTS.md',
  'CHAVE_CONFIGURADA.txt',
  'CHAVES_ADICIONADAS_SUCESSO.md',
  'CHAVES_IA_CONFIGURADAS.md',
  'COMO_ADICIONAR_GROQ.md',
  'COMO_CONFIGURAR_CHAVE_GEMINI.md',
  'COMO_CRIAR_TABELAS.md',
  'COMO_DAR_PERMISSOES.md',
  'COMO_TESTAR_INTEGRACAO.md',
  'CONFIGURACAO_COMPLETA_CHAVES.md',
  'CONFIGURACAO_CONCLUIDA.md',
  'CONFIGURACAO_FINAL_CHAVES.md',
  'CONFIGURACAO_FINAL_GROQ.md',
  'CONFIGURACAO_GRATUITA_FINAL.md',
  'CORRECAO_DADOS_INVALIDOS.md',
  'CORRECAO_ERRO_CIRCULAR.md',
  'CORRECAO_MODELO_GEMINI.md',
  'CORRECOES_AVALIACAO_IA.md',
  'CORRECOES_RATE_LIMIT_E_ROADMAP.md',
  'CORRECOES_REALIZADAS.md',
  'CORRIGIR_MODELO_GEMINI.md',
  'CORRIGIR_POSTGRESQL.md',
  'CRIAR_ENV_LOCAL.md',
  'DASHBOARD_ATUALIZADO.md',
  'ERRO_CIRCULAR_CORRIGIDO.md',
  'ERRO_GEMINI_CORRIGIDO.md',
  'GROQ_CONFIGURADO.md',
  'GUIA_VISUAL_PGADMIN.md',
  'IMPLEMENTACAO_COMPLETA.md',
  'INSTALACAO_NODEJS.md',
  'INSTALAR_NODEJS_AGORA.md',
  'INSTRUCOES_FINAIS_CORRECAO.md',
  'INSTRUCOES.md',
  'INTEGRACAO_FRONTEND_BACKEND.md',
  'LIMPAR_ARQUIVOS_ENV.md',
  'LINGUAGENS_E_TECNOLOGIAS.md',
  'MODELO_GROQ_ATUALIZADO.md',
  'MODELO_GROQ_CORRIGIDO.md',
  'MODELOS_CONFIGURADOS.md',
  'NOVO_SERVICO_GEMINI_DIRECT.md',
  'O_QUE_E_O_SIMBOLO_BLOQUEIO.md',
  'ONDE_COLOCAR_CHAVE_GEMINI.md',
  'PASSO_A_PASSO_PERMISSOES.md',
  'PASSO_A_PASSO_RESOLVER_USUARIO.md',
  'PERMISSOES_CORRETAS.md',
  'PERMISSOES_RESOLVIDAS.md',
  'RATE_LIMIT_AJUSTADO.md',
  'RATE_LIMIT_CORRIGIDO.md',
  'REORGANIZACAO.md',
  'REQUISITOS_SENHA.md',
  'RESOLVER_CASE_SENSITIVE.md',
  'RESOLVER_USUARIO_POSTGRES.md',
  'RESUMO_CORRECAO_FINAL.md',
  'RESUMO_CORRECOES.md',
  'RESUMO_LIMPEZA_ENV.md',
  'RESUMO_MODELOS_GRATUITOS.md',
  'RESUMO_SIMPLIFICACAO.md',
  'SERVIDOR_FUNCIONANDO.md',
  'SIMPLIFICADO_APENAS_GROQ.md',
  'SOLUCAO_ERRO_AVALIACAO.md',
  'SOLUCAO_ERRO_GEMINI.md',
  'SOLUCAO_FAILED_FETCH.md',
  'SOLUCAO_RAPIDA_PERMISSOES.md',
  'TABELAS_CRIADAS_SUCESSO.md',
  'TESTAR_API.md',
  'TROUBLESHOOTING.md',
  'TUDO_CONFIGURADO_GRATUITO.md',
  'typography.md',
  'USAR_APENAS_GROQ.md',
  'VERIFICAR_GEMINI.md',
  'VERIFICAR_USUARIO_POSTGRES.md'
];

console.log(`\n🗑️ Deletando ${tempFiles.length} arquivos temporários...`);

tempFiles.forEach(file => {
  const filePath = path.join(rootDir, file);
  if (fs.existsSync(filePath)) {
    fs.unlinkSync(filePath);
    console.log(`❌ Deletado: ${file}`);
  }
});

if (fs.existsSync(path.join(rootDir, 'documentation'))) {
  const files = fs.readdirSync(path.join(rootDir, 'documentation'));
  if (files.length === 0) {
    fs.rmdirSync(path.join(rootDir, 'documentation'));
    console.log('❌ Deletado diretório vazio: documentation');
  }
}

console.log('\n✅ Reorganização concluída!');
console.log('\n⚠️ Próximos passos manuais necessários:');
console.log('1. Mover arquivos do frontend para frontend/web/src/');
console.log('2. Remover comentários dos arquivos de código');
console.log('3. Corrigir imports quebrados');

