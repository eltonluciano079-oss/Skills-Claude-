---
name: goose
description: "Área: Agentes de IA. Instala, configura e usa o goose (aaif-goose/goose), agente open source em Rust da Linux Foundation para código, pesquisa e automação, com CLI e app desktop. Use quando pedirem para instalar ou configurar o goose, escolher provedor e modelo, rodar o goose sem interação (goose run) em scripts ou CI, criar e validar receitas (recipes) YAML com parâmetros, agendar receitas, ligar extensões MCP, usar skills e .goosehints, controlar permissões (GOOSE_MODE) ou rodar o goose como servidor ACP (Zed, apps próprios)."
---

# goose

Agente open source (Apache-2.0) mantido pela Agentic AI Foundation. Repositório: https://github.com/aaif-goose/goose. Docs: https://goose-docs.ai.
Conferida contra o goose CLI 1.62.0 (commit `c8a5a0b`). Os comandos marcados com ✓ foram rodados nessa versão. Em outra versão, confira com `goose <comando> --help`.

## Atenção

- No modo padrão (`GOOSE_MODE: auto`) o goose roda comandos e edita arquivos sem pedir licença. Para algo sensível, use `approve` ou `smart_approve`.
- Chaves de API ficam no keyring do sistema ou em `~/.config/goose/secrets.yaml`. Nunca as coloque no `config.yaml`, em receitas ou em commits.

## 1. Instalar

✓ CLI (Linux e macOS):

```bash
curl -fsSL https://github.com/aaif-goose/goose/releases/download/stable/download_cli.sh | CONFIGURE=false bash
```

- `CONFIGURE=false` pula o `goose configure` interativo (necessário em script, CI ou agente).
- `GOOSE_BIN_DIR` muda a pasta (padrão `~/.local/bin`, que precisa estar no `PATH`); `GOOSE_VERSION=v1.62.0` fixa a versão; `CANARY=true` pega a de desenvolvimento.
- App desktop (macOS, Linux, Windows): https://goose-docs.ai/docs/getting-started/installation.
- Atualizar: `goose update` (`--canary` para a de desenvolvimento).

✓ `goose info` mostra versão e caminhos: config em `~/.config/goose/config.yaml`, sessões em `~/.local/share/goose/sessions/sessions.db`, logs em `~/.local/state/goose/logs`.

## 2. Escolher provedor e modelo

Interativo: `goose configure` (provedor, modelo, extensões, permissões). Mais de 85 provedores: Anthropic, OpenAI, Gemini, OpenRouter, Bedrock, Ollama, modelos locais e outros.

✓ Sem interação (script, CI, contêiner), só com variáveis de ambiente:

```bash
export GOOSE_PROVIDER=anthropic
export GOOSE_MODEL=claude-sonnet-4-5
export ANTHROPIC_API_KEY=...        # a chave do provedor escolhido
export GOOSE_DISABLE_KEYRING=1      # máquina sem keyring (servidor, CI, contêiner)
```

Ou de forma persistente no `~/.config/goose/config.yaml`:

```yaml
active_provider: anthropic
providers:
  anthropic:
    enabled: true
    model: claude-sonnet-4-5
    configured: true
GOOSE_MODE: smart_approve      # auto | approve | smart_approve
GOOSE_MAX_TURNS: 50            # turnos sem intervenção (padrão 1000)
```

As variáveis `GOOSE_PROVIDER` e `GOOSE_MODEL` valem por cima do arquivo. `--provider` e `--model` em `goose run` valem por cima das duas.

## 3. Usar

| Tarefa | Comando |
|---|---|
| Conversa interativa | `goose session -n meu-projeto` |
| Retomar | `goose session --resume -n meu-projeto` (`--fork` cria cópia; `--history` mostra as mensagens) |
| ✓ Tarefa única, sem interação | `goose run -t "tarefa"` ou `goose run -i instrucoes.md` (`-i -` lê do stdin) |
| Só a resposta no stdout | `goose run -q -t "tarefa"` |
| Saída para automação | `goose run --output-format json` (ou `stream-json` para eventos) |
| Sem gravar sessão | `goose run --no-session -t "tarefa"` |
| Instrução de sistema extra | `goose run --system "Responda em português" -t "tarefa"` |
| Limitar o agente | `--max-turns 25`, `--max-tool-repetitions 3` |
| Listar, exportar e apagar sessões | `goose session list`, `goose session export -n nome -o sessao.md`, `goose session remove -n nome` |

`goose session remove` apaga sem volta; ele pede confirmação.

## 4. Extensões (MCP)

Tipos: `builtin` (ex.: `developer`, `memory`), `platform` (ex.: `computercontroller`, `summon`), `stdio` e `streamable_http`. SSE não é mais aceito; migre para `streamable_http`.

Só para uma sessão:

```bash
goose session --with-builtin developer
goose session --with-extension "memory:npx -y @modelcontextprotocol/server-memory"
goose session --with-streamable-http-extension "https://exemplo.com/mcp"
```

Dê nome com `nome:` na frente: sem ele a extensão leva o nome do lançador (`npx`), e as ferramentas viram `npx__...`.

Permanente, no `config.yaml`:

```yaml
extensions:
  developer:
    type: builtin
    name: developer
    enabled: true
    bundled: true
    timeout: 300
  arquivos:
    type: stdio
    name: arquivos
    enabled: true
    cmd: npx
    args: ["-y", "@modelcontextprotocol/server-filesystem", "/caminho"]
    env_keys: []
    envs: {}
    timeout: 300
    available_tools: []        # vazio = todas; liste nomes para restringir
  remoto:
    type: streamable_http
    name: remoto
    enabled: true
    uri: "https://exemplo.com/mcp"
    headers: {}
    timeout: 300
```

## 5. Receitas (recipes)

Receita é um YAML reutilizável com instruções, parâmetros, extensões e configurações. Use `.yaml`: a CLI não aceita `.yml`.

```yaml
version: "1.0.0"
title: "Resumo de repositório"
description: "Resume a estrutura de um repositório"
parameters:
  - key: pasta
    input_type: string          # string | number | boolean | date | file | select
    requirement: required       # required | optional | user_prompt
    description: "Pasta a resumir"
  - key: formato
    input_type: select
    requirement: optional
    default: "markdown"         # opcional exige default; required não aceita default
    options: [markdown, json]
    description: "Formato da saída"
extensions:
  - type: builtin
    name: developer
    timeout: 300
prompt: "Liste os arquivos de {{ pasta }} e resuma o projeto em {{ formato }}."
```

Regras:
- `title` e `description` são obrigatórios, mais `instructions` ou `prompt`. Sem interação (`goose run`), `prompt` é obrigatório.
- Parâmetro `file` lê o conteúdo do arquivo e não aceita `default`.
- Quando a receita lista `extensions`, só essas ficam ativas. Para subagentes, inclua `{type: platform, name: summon}`. Com `sub_recipes`, o `summon` entra sozinho.
- Outros campos: `instructions`, `settings` (provedor e modelo), `response` (saída estruturada por JSON Schema), `retry`, `sub_recipes`, `activities` (só no desktop).

Comandos:

```bash
goose recipe validate resumo.yaml                                  # ✓
goose run --recipe resumo.yaml --explain                           # ✓ mostra parâmetros e o que falta
goose run --recipe resumo.yaml --params pasta=. --render-recipe    # ✓ mostra a receita renderizada
goose run --recipe resumo.yaml --params pasta=.                    # roda e sai
goose run --recipe resumo.yaml --params pasta=. --interactive      # roda e continua na conversa
goose recipe list                                                  # pasta atual, GOOSE_RECIPE_PATH, GOOSE_RECIPE_GITHUB_REPO
goose recipe deeplink resumo.yaml -p pasta=.                       # link para o app desktop
```

Agendar (cron de 6 campos, com segundos):

```bash
goose schedule add --schedule-id relatorio --cron "0 0 9 * * *" --recipe-source ./resumo.yaml
goose schedule list
goose schedule run-now --schedule-id relatorio
goose schedule remove --schedule-id relatorio
```

## 6. Contexto: skills e .goosehints

- ✓ **Skills:** o goose lê `~/.agents/skills/`, `.agents/skills/` e também `~/.claude/skills/`, então as skills do Claude Code já funcionam nele. `goose skills list` mostra todas; na sessão, `/skills nome`. Plugins: `goose plugin install <url-git>` (vão para `~/.agents/plugins/`).
- **.goosehints:** instruções fixas. Global em `~/.config/goose/.goosehints`, local na pasta do projeto. Precisa da extensão `developer`. `CONTEXT_FILE_NAMES` faz ele ler outros arquivos (ex.: `AGENTS.md`, `CLAUDE.md`).

## 7. Servidor (ACP)

- `goose acp`: agente ACP por stdio, para editores como o Zed (o editor inicia o processo).
- `goose serve`: ACP por HTTP/WebSocket em `127.0.0.1:3284`. Defina antes `GOOSE_SERVER__SECRET_KEY=$(openssl rand -hex 32)`. Só use `--dangerously-unauthenticated` para cliente local confiável.
- Sem usuário para responder ao keyring (macOS pode travar): `GOOSE_DISABLE_KEYRING=1` e a chave do provedor por variável.

## 8. Problemas comuns

- ✓ **`error: No provider configured. Run 'goose configure' first.`**: falta `GOOSE_PROVIDER`/`GOOSE_MODEL` ou o `config.yaml`. Em script, use as variáveis da seção 2.
- ✓ **`Authentication failed ... 401 Unauthorized ... invalid x-api-key`**: chave errada ou ausente para o provedor.
- ✓ **`The $GOOSE_BIN_DIR is not in your PATH`** após instalar: acrescente `~/.local/bin` (ou a pasta escolhida) ao `PATH`.
- **Receita para pedindo parâmetro:** rode `--explain` e passe os que faltam com `--params chave=valor`.
- **Agente em laço:** `--max-tool-repetitions` e `--max-turns`.
- **Sessão travada ou estranha:** `goose session diagnostics` gera um relatório JSON; logs em `~/.local/state/goose/logs`.
