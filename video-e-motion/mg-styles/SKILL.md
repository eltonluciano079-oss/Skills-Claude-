---
name: mg-styles
description: >-
  Área: Design (vídeo e motion). 15 estilos de motion design com prompt de diretor, rubrica de júri e código de um filme de 10 s para cada: flat vector, line art, isométrico 2.5D, 3D
  render, cel/line boil, colagem, liquid, morph, Bauhaus, synthwave/VHS/Y2K, aurora/glass, 综艺花字, sticker explainer, pixel art e HUD/FUI cyberpunk. Use quando pedirem um vídeo,
  vinheta, abertura ou MG "no estilo" de um deles, um prompt de motion design, ou a revisão de um filme curto por júri.
---
Fonte: github.com/Vincentwei1021/mg-styles-15 (MIT, commit 3d7fcf7); filmes em vincentwei1021.github.io/mg-styles-15. Aqui: `prompts/<slug>.md` (brief completo de cada estilo),
`template.md` (como escrever um estilo novo) e `rubric.md` (júri).
## Estilos (1920×1080, salvo indicação)
`01-flat-vector` flat · `02-line-art` linha única · `03-isometric` 2.5D · `04-3d-render` 3D (Blender) · `05-cel-boil` cel/line boil · `06-collage` colagem · `07-liquid` liquid ·
`08-morph` morph · `09-bauhaus` Bauhaus · `10-synthwave` synthwave/VHS/Y2K · `12-aurora-glass` aurora/glass · `18-hanazi` 综艺花字 (1080×1920) · `19-paperclip` sticker explainer ·
`20-pixel` pixel art · `22-hud` HUD/FUI.
## Fluxo
1. Leia o prompt do estilo inteiro. Um brief do usuário substitui o `Creative seed`; o resto continua valendo. Estilo novo: escreva o prompt pelo `template.md`.
2. Base de trabalho sem os 420 MB de vídeos (troque `<slug>`):
   - `git clone --filter=blob:none --sparse https://github.com/Vincentwei1021/mg-styles-15.git mg && cd mg`
   - `git sparse-checkout set harness lib assets demos/<slug> && npm install && pip install -r requirements.txt`
3. Fontes não vêm no repositório: baixe as do filme para os caminhos de `assets/fonts/README.md` (OFL ou livres); sem elas a página troca de fonte ou não chega a `window.__ready`.
4. O filme é uma página: `window.DEMO = {width, height, fps, duration}`, `window.renderAt = async t => …`, depois `window.__ready = true`. Tudo é função de `t`, com aleatório
   semeado; imagem e som leem o mesmo `cues.json`. Som: `python3 demos/<slug>/audio.py` com `lib/audio` (−14 LUFS, pico ≤ −1 dBTP).
5. Render: `node harness/render.mjs demos/<slug>` (vídeo), `--stills 1,5,8` (quadros), `--scale 0.5` (prévia). Linux: `MG_CHROME=/opt/pw-browsers/chromium`; sem GPU, teste
   `MG_GPU_ARGS="--use-angle=swiftshader --enable-unsafe-swiftshader --no-sandbox"`. O render ainda não foi validado em contêiner.
6. Confira 10,000 s, resolução e fps, e `ffmpeg -i out/video.mp4 -af ebur128=peak=true -f null -` (≈ −14 LUFS, pico ≤ −1). Revise com `rubric.md` em outro agente, duas rodadas.
## Regras
- Só CC0, domínio público, OFL ou livre para uso comercial, tudo em `CREDITS.md` (fotos: skill `openverse`). Marcas inventadas. Chinês idiomático, pontuação CJK correta.
- Lançamento de produto com Remotion: prefira `cinetic`. Referência visual de marca: `awesome-design-md`.
