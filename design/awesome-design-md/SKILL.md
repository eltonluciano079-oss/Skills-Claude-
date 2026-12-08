---
name: awesome-design-md
description: >-
  Área: Design. Biblioteca com 134 DESIGN.md de sites reais (Apple, Stripe, Linear, Vercel, Airbnb, Claude, Notion e outros), com cores, tipografia, espaçamento, raios e
  componentes medidos. Use quando pedirem uma interface, landing page, tela ou tema com o visual de uma marca conhecida, um DESIGN.md para o projeto, referências de estilo, paleta ou
  escala tipográfica de um site.
---
Fonte: github.com/VoltAgent/awesome-design-md (MIT, commit 7bbe41f). Cada `designs/<slug>.md` é um DESIGN.md: front matter YAML (`colors`, `typography`, `rounded`, `spacing`,
`components`) e texto sobre o estilo. `INDEX.md` lista slug e estilo.
## Como usar
1. **Escolher a referência.** Marca citada: abra `designs/<slug>.md` (ex.: `stripe`, `linear.app`, `bmw-m`). Senão, leia `INDEX.md`, sugira 2 a 3 slugs com o motivo e espere a escolha.
2. **Ler o arquivo inteiro** antes de escrever código. Use os tokens exatos: hex, famílias, tamanhos, pesos, line-height, letter-spacing, raios e espaçamentos.
3. **Aplicar.** Interface: tokens viram variáveis CSS ou tema do Tailwind; componentes seguem `components`. Projeto: copie para `DESIGN.md` na raiz e ajuste nome, marca e cores do
   usuário. Mistura: base de um arquivo, só o item pedido de outro; diga a origem de cada parte.
4. **Fontes proprietárias** (SF Pro, Copernicus, Söhne): use o fallback da pilha ou uma fonte livre parecida e avise a troca.
5. **Busca rápida:** `ls designs/`, `grep -il "serif" designs/*.md`, `grep -i "dark" INDEX.md`; só os tokens = até o segundo `---` do arquivo.
## Regras
- Inspire-se, não clone: nada de logos, marcas, textos ou imagens do site. Não invente valores: token ausente, diga que foi assumido.
- Interface em português do Brasil, salvo pedido contrário. Combina com `designer`, `frontend-design` e `amaok-frontend-design`: esta dá a referência, aquelas constroem.
