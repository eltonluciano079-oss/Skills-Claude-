---
name: serena
description: "Área: Eficiência. Usa e configura o Serena (oraios/serena), servidor MCP que dá ao agente navegação e edição por símbolo via language servers (achar definição, referências, renomear, substituir corpo de função) sem ler arquivos inteiros. Use quando o servidor serena estiver disponível e a tarefa for entender ou mudar código (onde está X, quem chama Y, renomear Z, editar um método), quando pedirem para instalar ou configurar o Serena no Claude Code, ou quando as ferramentas initial_instructions e serena_repl aparecerem."
---

# Serena

Servidor MCP de navegação e edição de código por símbolo (MIT no núcleo SolidLSP, GPL-3.0 no aplicativo). Repositório: https://github.com/oraios/serena.
Conferido no Serena 2.1.0. Os itens marcados com ✓ foram rodados nessa versão.

## Como usar (Serena 2.x)

✓ No contexto `claude-code`, o Serena expõe só duas ferramentas: `initial_instructions` e `serena_repl`.

1. Chame `initial_instructions` uma vez por sessão. A resposta traz o **id da sessão**.
2. Chame `serena_repl` com `session` = esse id e `code` = Python. O objeto `s` dá acesso a tudo. A última expressão é o resultado (`print` não funciona).

✓ Fachadas (`s.info()` lista; `s.info("lsp.find_symbol")` documenta um método):

| Fachada | Métodos principais |
|---|---|
| `s.lsp` | `find_symbol`, `find_referencing_symbols`, `get_symbols_overview`, `find_declaration`, `find_implementations`, `rename_symbol`, `safe_delete_symbol`, `get_diagnostics_for_file` |
| `s.edit` | `replace_symbol_body`, `insert_after_symbol`, `insert_before_symbol`, `replace_content`, `replace_in_files` |
| `s.fs` | `find_file`, `list_dir`, `read_file`, `search_for_pattern`, `create_text_file` |
| `s.mem` | `list_memories`, `read_memory`, `write_memory`, `edit_memory`, `onboarding` (notas do projeto que persistem) |
| `s.shell` | `execute_shell_command` |

✓ Exemplos:

```python
s.lsp.find_symbol("Manus")                       # -> arquivo e linhas da classe
s.lsp.find_symbol("Manus/create", include_body=True)
s.lsp.get_symbols_overview("app/agent/manus.py")
s.lsp.find_referencing_symbols("Manus", "app/agent/manus.py")
```

Nomes de símbolo são caminhos dentro do arquivo: `Classe/metodo`; `/Classe/metodo` exige caminho completo; `[1]` escolhe uma sobrecarga.

Regras de uso:
- Prefira `get_symbols_overview` e `find_symbol` a ler o arquivo inteiro; leia o corpo (`include_body=True`) só do que vai mudar.
- Para editar uma função ou classe inteira, use `s.edit.replace_symbol_body`; para trechos menores, `replace_content` ou o `Edit` nativo.
- Use `max_answer_chars` quando o resultado puder ser grande.
- Na primeira vez num projeto, o Serena gera `.serena/project.yml` e sobe o language server; a primeira chamada demora mais.

## Instalar e ligar no Claude Code

✓

```bash
uv tool install -p 3.13 serena-agent
serena init
claude mcp add --scope user serena -- serena start-mcp-server --context claude-code --project-from-cwd
```

- `--project-from-cwd` usa a pasta onde o Claude Code foi aberto como projeto.
- ✓ Em servidor ou contêiner sem navegador, desligue a abertura do painel: em `~/.serena/serena_config.yml`, `web_dashboard_open_on_launch: false`. O painel continua em `http://localhost:24282/dashboard/`.
- Se o servidor demorar a subir, aumente o limite: `export MCP_TIMEOUT=60000`.
- Atualizar: `uv tool upgrade serena-agent`.
- Algumas linguagens precisam de dependências do language server; veja https://oraios.github.io/serena/01-about/020_programming-languages.html.

## Convivência

O Token Savior também navega por símbolo. Se os dois estiverem ligados, use o Token Savior no perfil `compact-only` para não duplicar ferramentas.
