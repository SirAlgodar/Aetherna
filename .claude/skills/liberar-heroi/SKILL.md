---
name: liberar-heroi
description: Passo a passo para tornar jogável um herói que hoje só aparece como bot (Draven, Malakai, Borug, Orochi, Nix, Gromm, Elowen), com a ficha de design de cada um e os pontos do index.html que precisam mudar. Use quando pedirem para liberar, implementar ou adicionar um herói, ou para criar o kit e os talentos de um deles.
---

# Liberar um herói jogável

Um herói jogável tem entrada em `HEROES` e em `TALENT_DATA`, kit próprio e artes. Os de `BOT_HEROES` usam uma habilidade genérica, escolhida em `botAbility` pela ausência em `TALENT_DATA`.

## Antes de escrever código

1. Leia a ficha do herói em [fichas.md](fichas.md). Ela é inspiração de kit, não especificação: nomes e ideias vêm dela; números, regras e classe vêm do jogo.
2. Compare com a entrada atual em `BOT_HEROES`. Classe, recurso e alcance divergem em vários heróis. Se a diferença mudar o papel do herói, pergunte qual vale.
3. Confira os assets. Sem eles o jogo cai no desenho reserva, então avise o que falta; não gere nem copie arte de outro herói.

   | Arquivo | Situação dos 7 |
   |---|---|
   | `assets/sprites/<id>_8dir.webp`, `<id>_retrato.webp` | existem |
   | `assets/herois/<id>.webp` | existem |
   | `assets/sprites/<id>_walk.webp`, `<id>_action.webp` | faltam |
   | `assets/herois-idle/<id>/frame_00.webp` a `frame_07.webp` | faltam |

4. Use a Vex como modelo. Este comando lista quase todos os pontos ligados a um herói:

   ```bash
   grep -nwE 'vex' index.html | cut -c1-200
   ```

## O que mudar no `index.html`

Dados:

- `HEROES`: mova a entrada de `BOT_HEROES` para cá com `HD({...})` e complete `faction`, `quote`, `lore`, `passive`, `q`, `w`, `e`, `ultA`, `ultB` e `st`. Não deixe o herói nas duas listas, porque `pickTeams` junta as duas no sorteio.
- `TALENT_DATA`: 2 opções em cada nível (1, 4, 7, 10, 13, 16 e 20). No 10, os efeitos são sempre `ultA` e `ultB`.
- `WARD_TRAIT_HEROES`: não inclua o herói sem pedido. `pickTeams` conta com exatamente duas suportes de sentinela.
- `HEALER_IDS`: inclua se o kit cura.

Kit:

- Cadeia `if(id==="kaelen") ... else if(id==="vex")`, depois de `castAbilityFor`: Q, W, E e as duas Ultimates.
- `applyTalent` e os pontos que leem `u.flags`: todo talento precisa de efeito real. Reaproveite os efeitos genéricos (`hp`, `swift`, `damage`, `cdr`...) quando servirem. Vários deles só afetam o jogador (`if(u.isPlayer)`).
- Passivo: em geral fica em `damage`, `kill` ou na atualização geral.
- `quietCast`, em `castAbilityFor`: habilidades que não revelam quem está no arbusto.
- `botAbility`: mira em aliado para cura e escudo, e uso defensivo da Ultimate.

Apresentação e controles:

- `ABILITY_ICONS`, `ABILITY_AIM` (mira no celular), `CAST_COLORS`, `SHORT_CAST`.
- `castSfx`, `castPoseStyle`, `castTelegraph` e as tabelas de partículas e projéteis por id.
- `HERO_HEIGHT_SCALE`, junto com a tabela de `docs/herois-alturas.md`.
- `HERO_IDLE_FRAMES`, só quando os 8 frames existirem.
- `WALK_COLS`, só quando `_walk` e `_action` existirem: `ACTION_IDS` aponta para a mesma tabela.
- Partículas da tela de seleção (`case "vex"`) e CSS `.hero-art[data-hero="vex"]`.
- `HERO_SPRITE_SCALE` e `ANIM_PROFILES`: a maioria dos 7 já tem valor; confira antes de criar.
- Textos e comentários que dizem "8 campeões jogáveis", inclusive no `README.md`.

## Regras do jogo que a ficha contraria

- A Ultimate destrava no nível 10, com a escolha entre as duas versões.
- "Talento gratuito" não existe no jogo. No Sylas, a ideia virou um bônus temporário (`sy_dragkill`); siga esse caminho ou pergunte.
- Dano, alcance e recarga saem da comparação com um herói jogável de classe parecida, nunca direto da ficha.

## Conferir no navegador

Use `window.__aeterna` (`startMatch`, `gainXP`, `castAbilityFor`, `applyTalent`) para chegar rápido a cada estado:

- Q, W, E e as duas Ultimates, com mouse e com mira por toque.
- Os 14 talentos, um a um, com efeito visível.
- O herói como jogador, como bot aliado e como bot inimigo.
- Seleção com filtro de classe, retrato, altura e placar do TAB.
- Partida inteira sem erro no console.

Informe o que foi testado e o que não foi. Balanceamento só se confirma com partidas reais.
