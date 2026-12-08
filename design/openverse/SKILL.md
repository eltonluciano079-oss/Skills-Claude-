---
name: openverse
description: >-
  Área: Design. Busca e baixa imagens e áudios de licença aberta (Creative Commons e domínio público, mais de 800 milhões) pela API do Openverse, com a atribuição pronta. Use quando
  pedirem foto, ilustração, textura, ícone, música, efeito sonoro ou trilha livre de direitos para site, landing page, design, vídeo ou apresentação, ou "imagem que eu possa usar".
---
API pública do Openverse (WordPress, MIT): `https://api.openverse.org/v1`. Sem chave: 100 pedidos/min, 1000/dia, `page_size` até 20. Resposta 429: espere e faça menos buscas.
## Buscar
- Imagens: `curl -s "https://api.openverse.org/v1/images/?q=<termos>&license_type=commercial&page_size=20"`; áudio: troque `images` por `audio`.
- Imagem: `category=photograph|illustration|digitized_artwork`, `aspect_ratio=wide|tall|square`, `size=small|medium|large`, `extension=jpg,png,svg`.
- Áudio: `length=short|medium|long`, `category=music`. Efeitos sonoros quase nunca têm categoria: busque pelo termo ("click", "whoosh") com `length=short`.
- Comuns: `license=cc0,pdm,by,by-sa`, `license_type=commercial,modification`, `source=<fonte>`, `mature=false`, `page=2`. Item: `/v1/images/<id>/`; parecidos: `.../<id>/related/`.
- Campos: `id`, `title`, `url` (arquivo), `thumbnail`, `width`, `height`, `license`, `license_version`, `creator`, `foreign_landing_url`, `attribution` (pronta), `duration` (ms).
## Licença
- Uso comercial: `license_type=commercial`, nunca `nc`. Vai editar ou recortar: some `modification`, nunca `nd`. Sem atribuição possível: só `cc0` ou `pdm`.
- `by-sa`: a obra derivada herda a licença; avise. Confira a licença na `foreign_landing_url` antes de entregar: o índice pode estar desatualizado.
## Entregar
1. Mostre 3 a 6 opções (título, miniatura, tamanho, licença, fonte) e espere a escolha. Para destaque, prefira `width` de 1600 px ou mais.
2. Baixe de `url` para a pasta de assets do projeto, com nome curto em minúsculas.
3. Registre cada arquivo em `CREDITS.md` com `attribution` e o link da fonte; em site ou vídeo, ponha a atribuição também no rodapé, na descrição ou nos créditos.
Combina com `designer`, `cinetic`, `mg-styles` e `awesome-design-md`. Nada de marcas, logos ou pessoas identificáveis em anúncio sem autorização de imagem.
