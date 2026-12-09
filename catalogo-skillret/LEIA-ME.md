# Catálogo SkillRet (17.810 skills)

Cópia do dataset público `ThakiCloud/SKILLRET` (Hugging Face, paper arXiv 2605.05726).

- Cada pasta tem `SKILL.md` (conteúdo original, sem alterações) e `meta.json` (id, nome, autor, licença, repo e URL de origem).
- `INDICE.csv` lista todas as skills com licença e origem.
- Licenças: MIT (15.570) e Apache-2.0 (2.240). Mantenha a atribuição em `meta.json` ao redistribuir.
- Só `SKILL.md` foi baixado; pastas `references/`, `scripts/` e similares das skills originais não estão aqui.
- Esta pasta NÃO é instalada pelo `install.sh` por padrão, para não carregar 17 mil skills em toda sessão. Para instalar uma skill, copie a pasta para `~/.claude/skills` ou chame `./install.sh catalogo-skillret` (instala tudo; use com cuidado).
