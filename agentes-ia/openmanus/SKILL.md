---
name: openmanus
description: "Área: Agentes de IA. Instala, configura, roda e estende o OpenManus (FoundationAgents/OpenManus), agente generalista open source em Python que executa tarefas com Python, editor de arquivos, navegador (Browser Use) e servidores MCP. Use quando pedirem um agente autônomo estilo Manus, rodar o OpenManus, configurar o config.toml com Claude/OpenAI/Ollama/Bedrock/Azure, ligar servidores MCP a ele, criar uma ferramenta ou agente novo, o fluxo multiagente (run_flow), ou expor as ferramentas do OpenManus ao Claude Code via MCP."
---

# OpenManus

Agente generalista em Python (MIT) do time do MetaGPT. Repositório: https://github.com/FoundationAgents/OpenManus.
Esta skill foi conferida contra o commit `3309bf4`, com Python 3.13 (exemplos das seções 5 a 7 testados). Se o repositório mudou, confira os arquivos citados antes de afirmar algo.

## Atenção antes de rodar

O agente executa código Python e edita arquivos na máquina onde roda, e o navegador age em sites reais.
Rode numa pasta descartável, num contêiner (há `Dockerfile` na raiz) ou com `[sandbox] use_sandbox = true`.
Nunca faça commit do `config/config.toml`: ele guarda as chaves de API.

## 1. Instalar

```bash
git clone https://github.com/FoundationAgents/OpenManus.git
cd OpenManus
uv venv --python 3.12
source .venv/bin/activate
uv pip install -r requirements.txt
```

Sem `uv`: `conda create -n open_manus python=3.12`, depois `pip install -r requirements.txt`.

Navegador: o agente `Manus` sobe sozinho o Browser Use CLI 3.0 como servidor MCP (`uvx browser-use --cli-mcp`).
- Diagnóstico e instalação do Chromium: `uvx browser-use --doctor` e `uvx browser-use install`.
- Navegador na nuvem: `export BROWSER_USE_API_KEY="bu_..."`.
- Navegador já aberto: `BU_CDP_URL`, `BU_CDP_WS` ou `BU_NAME`.
- Desligar: `OPENMANUS_DISABLE_BROWSER_USE=1`.
- BrowserGym ainda pede `playwright install`.

## 2. Configurar o modelo

```bash
cp config/config.example.toml config/config.toml
```

**Obrigatório:** o `config.toml` precisa de uma seção `[daytona]`, mesmo sem usar o Daytona. Sem ela, todo comando falha com `ValidationError: 1 validation error for DaytonaSettings daytona_api_key Field required`. Acrescente ao fim:

```toml
[daytona]
daytona_api_key = ""
```

O exemplo padrão já usa a API da Anthropic. Há modelos prontos em `config/`: `config.example-model-anthropic.toml`, `-azure`, `-google`, `-ollama`, `-ppio`, `-jiekouai`, e `config.example-daytona.toml` (sandbox Daytona).

```toml
[llm]
model = "claude-3-7-sonnet-20250219"       # troque por um modelo atual
base_url = "https://api.anthropic.com/v1/"
api_key = "SUA_CHAVE"
max_tokens = 8192
temperature = 0.0

[llm.vision]                               # modelo para imagens (opcional)
model = "claude-3-7-sonnet-20250219"
base_url = "https://api.anthropic.com/v1/"
api_key = "SUA_CHAVE"
```

`api_type` muda o provedor: `"aws"` (Bedrock, `model` = ID do Bedrock), `"azure"` (com `api_version`), `"ollama"` (`base_url = "http://localhost:11434/v1"`). Sem `api_type`, o cliente é compatível com a API da OpenAI.

Seções opcionais do `config.toml`:
- `[browser]`: `headless`, `chrome_instance_path`, `cdp_url`, `wss_url`, `[browser.proxy]`.
- `[search]`: `engine` (`Google`, `Baidu`, `DuckDuckGo`, `Bing`) e `fallback_engines`.
- `[sandbox]`: `use_sandbox`, `image`, `memory_limit`, `cpu_limit`, `timeout`, `network_enabled` (Docker).
- `[runflow]`: `use_data_analysis_agent = true` liga o agente de análise de dados no fluxo.

## 3. Rodar

| Modo | Comando | Quando usar |
|---|---|---|
| Agente único | `python main.py --prompt "tarefa"` | Padrão. Sem `--prompt`, pergunta no terminal. |
| Agente MCP | `python run_mcp.py -c stdio -p "tarefa"` | Agente que só usa as ferramentas do servidor MCP do OpenManus. `-c sse --server-url http://127.0.0.1:8000/sse` para SSE; `-i` interativo. |
| Multiagente | `python run_flow.py` | `PlanningFlow`: planeja passos e distribui entre `Manus` e, se ligado, `DataAnalysis`. Instável segundo o próprio README. Tempo-limite de 1 h. |
| Servidor MCP | `python run_mcp_server.py` | Expõe `bash`, `str_replace_editor` e `terminate` por stdio para outro cliente MCP. |

Arquivos gerados ficam em `workspace/`. O `Manus` para em `max_steps = 20` ou quando chama `terminate`.

O agente `DataAnalysis` precisa do Node 18+ e de `npm install` em `app/tool/chart_visualization`.

## 4. Ligar servidores MCP ao agente

Crie `config/mcp.json` (modelo em `config/mcp.example.json`). Tipos aceitos: `sse` (com `url`) e `stdio` (com `command` e `args`).

```json
{
  "mcpServers": {
    "meu-sse": { "type": "sse", "url": "http://localhost:8000/sse" },
    "arquivos": { "type": "stdio", "command": "npx", "args": ["-y", "@modelcontextprotocol/server-filesystem", "/caminho"] }
  }
}
```

O `Manus.create()` conecta a todos no início. As ferramentas de cada servidor recebem o id do servidor como prefixo.

## 5. Usar o OpenManus a partir do Claude Code

```bash
claude mcp add openmanus -- /caminho/OpenManus/.venv/bin/python /caminho/OpenManus/run_mcp_server.py
```

O Claude Code passa a ver `bash`, `str_replace_editor` e `terminate` do OpenManus. Isso dá ferramentas, não o agente inteiro: o raciocínio continua com o Claude.

## 6. Criar uma ferramenta

Herde de `BaseTool` (`app/tool/base.py`). `parameters` é um JSON Schema; `execute` é assíncrono e devolve texto ou `ToolResult`.

```python
from app.tool.base import BaseTool, ToolResult

class Cotacao(BaseTool):
    name: str = "cotacao"
    description: str = "Devolve a cotação atual de uma moeda em reais."
    parameters: dict = {
        "type": "object",
        "properties": {"moeda": {"type": "string", "description": "Código ISO, ex.: USD"}},
        "required": ["moeda"],
    }

    async def execute(self, moeda: str) -> ToolResult:
        valor = ...  # busque a cotação aqui
        return ToolResult(output=f"1 {moeda} = R$ {valor}")
```

Registre no agente antes de rodar:

```python
from app.agent.manus import Manus

agent = await Manus.create()
agent.available_tools.add_tool(Cotacao())
await agent.run("Quanto vale 1 USD hoje?")
await agent.cleanup()
```

Sempre chame `cleanup()` no fim (fecha os servidores MCP), como faz `main.py`.

## 7. Criar um agente

Herde de `ToolCallAgent` (`app/agent/toolcall.py`), como `Manus`, `SWEAgent` (`swe.py`) e `DataAnalysis` (`data_analysis.py`):

```python
from pydantic import Field
from app.agent.toolcall import ToolCallAgent
from app.tool import Terminate, ToolCollection
from app.tool.python_execute import PythonExecute

class Pesquisador(ToolCallAgent):
    name: str = "pesquisador"
    description: str = "Pesquisa e resume fontes."
    system_prompt: str = "Você pesquisa e cita as fontes."
    next_step_prompt: str = "Qual o próximo passo? Chame terminate ao terminar."
    max_steps: int = 15
    available_tools: ToolCollection = Field(
        default_factory=lambda: ToolCollection(PythonExecute(), Terminate())
    )
    special_tool_names: list[str] = Field(default_factory=lambda: [Terminate().name])
```

Para usá-lo no fluxo, acrescente-o ao dicionário `agents` de `run_flow.py`.

## 8. Problemas comuns

- **Para no meio sem resultado:** atingiu `max_steps`. Aumente no agente ou divida a tarefa.
- **`Failed to connect to Browser Use CLI 3.0`:** falta `uv`/`uvx` no PATH ou o Chromium. Rode `uvx browser-use --doctor`, ou desligue com `OPENMANUS_DISABLE_BROWSER_USE=1`.
- **`Failed to load MCP server config`:** `config/mcp.json` inválido ou sem `type`.
- **`python_execute` corta o código:** o tempo-limite padrão é 5 s; código longo deve virar script e rodar por arquivo.
- **`validation error for DaytonaSettings`:** falta a seção `[daytona]` (ver seção 2).
- **Erro de chave ou modelo:** confira `[llm]` e `[llm.vision]`; os dois são lidos.
