---
name: claude-context
description: "Área: Eficiência. Instala, configura e usa o Claude Context (zilliztech/claude-context), servidor MCP de busca semântica no código: indexa o repositório com embeddings num banco vetorial (Milvus ou Zilliz Cloud) e devolve só os trechos relevantes, em vez de o agente ler pastas inteiras. Use quando pedirem busca semântica no código, indexar um repositório grande para o Claude Code, configurar o Claude Context com OpenAI, VoyageAI, Gemini ou Ollama, ou quando as ferramentas index_codebase e search_code aparecerem."
---

# Claude Context

Servidor MCP (MIT) da Zilliz. Repositório: https://github.com/zilliztech/claude-context. Pacote: `@zilliz/claude-context-mcp`.
Esta skill foi escrita a partir da documentação (commit `c5326cc`). O servidor **não foi testado** porque precisa de chaves externas.

## Requisitos (sem eles o servidor não sobe)

1. **Banco vetorial:** Zilliz Cloud (tem plano grátis: endereço público + chave) ou um Milvus próprio (`MILVUS_ADDRESS`, `MILVUS_TOKEN`).
2. **Embeddings**, um destes:
   - OpenAI: `OPENAI_API_KEY` (padrão, `EMBEDDING_PROVIDER=OpenAI`)
   - VoyageAI: `EMBEDDING_PROVIDER=VoyageAI` + `VOYAGEAI_API_KEY`
   - Gemini: `EMBEDDING_PROVIDER=Gemini` + `GEMINI_API_KEY`
   - Ollama local, sem chave: `EMBEDDING_PROVIDER=Ollama` + `OLLAMA_HOST=http://127.0.0.1:11434` + `OLLAMA_MODEL` (um modelo de embedding baixado, ex.: `nomic-embed-text`)

## Ligar no Claude Code

```bash
claude mcp add claude-context \
  -e OPENAI_API_KEY=... \
  -e MILVUS_ADDRESS=<endpoint-publico-zilliz> \
  -e MILVUS_TOKEN=... \
  -- npx @zilliz/claude-context-mcp@latest
```

Acrescente `--scope user` para valer em todos os projetos. Não grave chaves em arquivos versionados.

## Usar

1. Indexe o repositório uma vez (`index_codebase` com o caminho absoluto). Repositórios grandes demoram; acompanhe com `get_indexing_status`.
2. Busque com `search_code` em linguagem natural ("onde validamos o token JWT") e leia só os trechos devolvidos.
3. Reindexe após mudanças grandes; `clear_index` apaga o índice.

As quatro ferramentas (`index_codebase`, `search_code`, `get_indexing_status`, `clear_index`) foram conferidas no código-fonte. `EMBEDDING_MODEL` troca o modelo de embedding.

## Quando vale a pena

- Repositórios grandes, onde `grep` devolve ruído demais ou a busca é por conceito, não por nome.
- Para achar um símbolo pelo nome, Serena ou Token Savior são mais baratos e não precisam de banco vetorial.
