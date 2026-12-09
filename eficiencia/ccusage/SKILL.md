---
name: ccusage
description: "Área: Eficiência. Mede o uso e o custo de tokens do Claude Code (e de outros agentes) com o ccusage, lendo os registros locais de sessão: relatórios por dia, semana, mês, sessão e bloco de cobrança de 5 horas, em tabela ou JSON. Use quando perguntarem quanto gastaram, quantos tokens usaram, o custo de hoje, desta semana ou de uma sessão, quanto falta do bloco atual, ou pedirem para comparar o consumo antes e depois de uma otimização."
---

# ccusage

CLI (MIT) que lê os registros locais do Claude Code (`~/.claude/projects/**/*.jsonl`) e calcula tokens e custo. Repositório: https://github.com/ccusage/ccusage.
Conferido no ccusage 20.1.2 (✓ = rodado nessa versão).

## Instalar

```bash
npm i -g ccusage        # ou sem instalar: npx ccusage@latest
```

## Comandos

| Pergunta | Comando |
|---|---|
| ✓ Custo por dia | `ccusage daily` (`--since 20261201 --until 20261231` para filtrar) |
| Por semana / mês | `ccusage weekly`, `ccusage monthly` |
| Por sessão | `ccusage session` |
| Bloco de cobrança de 5 h atual | `ccusage blocks --active` (`--live` acompanha em tempo real) |
| Saída para script | acrescente `--json` |
| Linha de status do Claude Code | `ccusage statusline` (beta; usado no `statusLine` do `settings.json`) |

✓ A tabela mostra, por dia e modelo: entrada, saída, criação e leitura de cache, total de tokens e custo em dólares.

## Cuidados ao interpretar

- O custo é **estimado** a partir dos preços públicos da API. Em plano por assinatura, ele mede volume, não o que você paga.
- Ele só vê os registros **desta máquina**. Numa sessão na nuvem, o contêiner é novo a cada sessão, então o histórico é só da sessão atual.
- Leitura de cache costuma ser a maior parte dos tokens e é bem mais barata que entrada nova; olhe o custo, não só o total.
- Para medir uma otimização, rode o mesmo tipo de tarefa antes e depois e compare `ccusage session --json`.
