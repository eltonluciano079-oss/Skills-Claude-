---
name: token-savior
description: "Área: Eficiência. Instala, configura e usa o Token Savior (Mibayy/token-savior), servidor MCP que indexa o código por símbolo (funções, classes, chamadas) para o agente navegar sem ler arquivos inteiros, com memória persistente entre sessões e reescrita de comandos Bash para gastar menos tokens. Use quando pedirem para economizar tokens ou custo no Claude Code, instalar ou configurar o Token Savior, escolher um perfil (optimized, compact-only, full), ligar os hooks com ts init, ou usar ferramentas como find_symbol, get_full_context, search_codebase, find_dead_code e detect_breaking_changes."
---

# Token Savior

Servidor MCP em Python (MIT). Repositório: https://github.com/Mibayy/token-savior. Pacote no PyPI: `token-savior-recall`.
Conferido contra a versão 4.24.0 (commit `9d407c5`). Os itens marcados com ✓ foram rodados nessa versão.

Ele trabalha em três camadas, e cada uma pode ser ligada à parte:
1. **Navegação por símbolo (MCP):** indexa o projeto e responde "onde está X", "o código de Y" e "quem chama Z" sem ler o arquivo inteiro.
2. **Memória persistente:** guarda decisões, correções e convenções em SQLite e as reinjeta na sessão seguinte.
3. **Camada Bash (hooks):** reescreve comandos antes de rodar e guarda a saída completa para depois da compactação.

Os números de economia do README (-80% de tokens, -45% de custo) são medidos pelo autor e, segundo ele próprio, não são verificáveis de forma independente.

## 1. Instalar o servidor

✓

```bash
python3 -m venv ~/.local/token-savior-venv
~/.local/token-savior-venv/bin/pip install "token-savior-recall[mcp]"
# busca vetorial opcional na memória:
~/.local/token-savior-venv/bin/pip install "token-savior-recall[mcp,memory-vector]"
```

Isso instala os comandos `token-savior` (servidor MCP), `ts` (CLI) e `token-savior-dashboard`.

## 2. Ligar ao Claude Code

No `.mcp.json` do projeto, ou com `claude mcp add`:

```json
{
  "mcpServers": {
    "token-savior": {
      "command": "/home/VOCE/.local/token-savior-venv/bin/token-savior",
      "alwaysLoad": true,
      "env": {
        "WORKSPACE_ROOTS": "/caminho/projeto1,/caminho/projeto2",
        "TOKEN_SAVIOR_CLIENT": "claude-code",
        "TOKEN_SAVIOR_PROFILE": "optimized"
      }
    }
  }
}
```

- Use o caminho absoluto do executável (troque `/home/VOCE`); o `~` não é expandido.
- **`"alwaysLoad": true` é essencial.** Sem ele, as ferramentas ficam atrás da busca de ferramentas adiada (ToolSearch), o modelo continua usando `Read` e `Grep`, e a economia some. O autor mediu uma chamada em 143 sessões sem essa opção.
- `WORKSPACE_ROOTS` aceita um caminho ou vários, separados por vírgula. Na primeira chamada ele indexa o projeto (✓ 81 arquivos e 12 mil linhas em 0,4 s).

## 3. Perfis (`TOKEN_SAVIOR_PROFILE`)

| Perfil | Ferramentas | Manifesto | Quando |
|---|---:|---:|---|
| `optimized` | 15 | ~1,5 mil tokens | Padrão recomendado |
| `compact-only` | 1 | ~0,3 mil | Só a camada Bash, quando outro servidor já faz a navegação (ex.: serena) |
| `auto` | variável | ~1–2 mil | Adaptativo, experimental |
| `full` | 68 | ~6 mil | Tudo, inclusive memória (`memory_*`) e `ts_discover`. **É o padrão se a variável não for definida.** |

`tiny` e `lean` ainda existem, mas o código os marca como obsoletos. O `optimized` não expõe as ferramentas de memória: nele, a memória só funciona pelos hooks (seção 5).

✓ Ferramentas do `optimized`: `find_symbol`, `get_function_source`, `get_full_context`, `get_call_chain`, `search_codebase`, `ts_search`, `replace_symbol_source`, `add_field_to_model`, `get_git_status`, `get_entry_points`, `analyze_config`, `find_dead_code`, `detect_breaking_changes`, `find_semantic_duplicates`, `switch_project`.

## 4. Usar bem as ferramentas

Troque a sequência ler, buscar e ler de novo por uma chamada:

| Em vez de | Use |
|---|---|
| `grep` + `Read` para achar uma definição | ✓ `find_symbol(name="Classe")`, que devolve arquivo e linhas (ex.: `@F:app/agent/manus.py @S:Manus @T:class @L:41-203`) |
| Ler o arquivo para ver uma função | `get_function_source` |
| Ler a função, quem a chama e as dependências | `get_full_context` |
| Seguir chamadas à mão | `get_call_chain` |
| `grep` no projeto | `search_codebase` (diz a função de cada ocorrência) |
| Editar uma função inteira | `replace_symbol_source` (mantém o índice em dia) |
| Ver o impacto de uma mudança | `detect_breaking_changes`, `find_dead_code` |

Para uma edição pequena, o `Edit` nativo com leitura parcial já é barato; o ganho maior está na navegação.

A CLI `ts` faz o mesmo no terminal: `ts get <símbolo>`, `ts ctx <símbolo>`, `ts search <regex>`, `ts structure <arquivo>`, `ts find-dead-code`, `ts gain` (tokens economizados).

## 5. Hooks (opcional e invasivo)

```bash
export TS_BASH_REWRITE=1      # PreToolUse: reescreve o comando antes de rodar; reduz de fato o turno
export TS_BASH_COMPACT=1      # PostToolUse: guarda a saída completa; não reduz o turno atual
ts init --agent claude --dry-run          # mostra o diff sem gravar
ts init --agent claude --global --yes     # grava em ~/.claude/settings.json (faz backup .bak-<data>)
```

✓ O `ts init --agent claude` acrescenta 10 hooks: `PreToolUse` em `Bash`, `Read`, `Edit` e `Write` (reescrita, memória e um "discipline guard"), `PostToolUse`, `SessionStart`, `UserPromptSubmit`, `PreCompact`, `Stop` e `SessionEnd`. Isso muda o comportamento de todas as sessões. Sempre rode `--dry-run` primeiro e mostre o diff ao usuário antes de gravar. Para desfazer, restaure o backup.

Outras chaves: `TS_MEMORY_DISABLE=1` desliga a memória; `TS_DISCIPLINE=1` liga a disciplina de saída no estilo Ponytail; `TS_BASH_REWRITE_LOG=<arquivo.jsonl>` registra cada reescrita.

## 6. Convivência com outras ferramentas

- **Caveman e Ponytail:** reduzem a saída do modelo, e o Token Savior reduz a entrada. Os dois se complementam.
- **serena** (navegação por símbolo): use o Token Savior como `compact-only`.
- **Outro compactador de saída do Bash:** escolha um dos dois; `TS_BASH_COMPACT=0` desliga o deste.

## 7. Problemas comuns

- **O agente nunca chama as ferramentas:** falta `"alwaysLoad": true`. Confira com `ts_discover(format="adoption")` (existe nos perfis `full` e `compact-only`) ou veja se `find_symbol` aparece nas chamadas.
- ✓ **`sqlite-vec not installed; vector search disabled`:** é só um aviso. Instale o extra `memory-vector` se quiser busca vetorial.
- **Resultado de outro projeto:** use `switch_project` ou `ts use <projeto>`.
