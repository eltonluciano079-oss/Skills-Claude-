# Skills Claude

Skills para o Claude (Claude Code e claude.ai), separadas por categoria. Cada pasta com um `SKILL.md` é uma skill.

| Categoria | Skill | O que faz | Origem e licença |
|---|---|---|---|
| Design | [`awesome-design-md`](design/awesome-design-md) | 134 DESIGN.md de sites reais (cores, tipografia, espaçamento, componentes) para criar interfaces no visual de uma marca | [VoltAgent/awesome-design-md](https://github.com/VoltAgent/awesome-design-md) `7bbe41f`, MIT |
| Design | [`openverse`](design/openverse) | Busca e baixa imagens e áudios de licença aberta pela API do Openverse, com a atribuição pronta | Escrita aqui, MIT |
| Vídeo e motion | [`cinetic`](video-e-motion/cinetic) | Filmes de lançamento e motion design com Remotion: roteiro, batidas, tipografia, som e render | [Leonxlnx/cinetic](https://github.com/Leonxlnx/cinetic) `9525231`, MIT |
| Vídeo e motion | [`mg-styles`](video-e-motion/mg-styles) | 15 estilos de motion design com prompt de diretor, rubrica de júri e template | [Vincentwei1021/mg-styles-15](https://github.com/Vincentwei1021/mg-styles-15) `3d7fcf7`, MIT |
| Desenvolvimento | [`onp-spec-driven`](desenvolvimento/onp-spec-driven) | Desenvolvimento ancorado em especificações: PRD, ADR, specs, plano, execução e verificação | [onovoprogramador/onp-spec-driven](https://github.com/onovoprogramador/onp-spec-driven) `89320c0`, MIT |

As skills de terceiros mantêm a licença e o texto originais. A única mudança nelas é a descrição, que começa com a área
(ex.: `Área: Design.`) para agrupar as skills.

## Instalar

**Claude Code (Linux e macOS)**, em todas as skills ou só numa categoria:

```bash
git clone --depth 1 https://github.com/eltonluciano079-oss/Skills-Claude-.git && ./Skills-Claude-/install.sh
```

```bash
./Skills-Claude-/install.sh design
```

O script copia cada skill para `~/.claude/skills/<nome>`, substituindo a versão anterior.

**Sessões do Claude Code na nuvem:** ponha no script de configuração do ambiente:

```bash
git clone -q --depth 1 https://github.com/eltonluciano079-oss/Skills-Claude-.git /tmp/skills-claude && /tmp/skills-claude/install.sh; rm -rf /tmp/skills-claude; exit 0
```

**claude.ai (chat e app desktop):** compacte a pasta da skill em `.zip` e envie em Configurações → Capacidades → Skills.

## Adicionar uma skill

1. Crie `<categoria>/<nome>/SKILL.md` com `name` e `description`; comece a descrição com a área (`Área: Design.`).
2. Traga junto a licença da origem, se for de terceiros, e acrescente uma linha na tabela acima.
3. Categoria nova é só uma pasta nova: o `install.sh` lê todas.
