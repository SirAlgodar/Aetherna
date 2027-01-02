---
name: identidade-visual
description: Paleta, legibilidade e formato de sprites do Aetherna Nexus. Use ao criar ou mudar qualquer coisa visual no jogo, como HUD, telas, efeitos, partículas, telegraphs, números flutuantes, sprites ou retratos.
---

# Identidade visual

Pixel art 16/32-bit, com azul e frio de um lado e vermelho e quente do outro. Mudança visual não altera dano, tempo de jogo nem hitbox.

## Cores por função

| Função | Cor |
|---|---|
| Time azul (aliado) | `#00E5FF` |
| Time vermelho (inimigo) | `#FF4136` |
| Evento de mapa e Corrupção | `#8A2BE2` |
| Cura | `#44FF88` |
| Nível e recompensa | `#FFD75E` |
| Talento e destaque da interface | `#4ECCA3` |
| Erro na interface | `#E94560` |

- No CSS, use as variáveis de `:root` (`--cyan`, `--red`, `--purple`, `--gold`, `--accent`, `--erro`) em vez de repetir o hexadecimal.
- Cor de time indica lado: anel, barra, projétil de torre, minimapa. Cor de herói (`main`, `accent`, `CAST_COLORS`) indica quem é, e o mesmo herói pode estar em qualquer time. Não pinte a roupa do herói com a cor do time.
- Um efeito novo não deve usar a cor de outra função da tabela.

## Legibilidade

- Número flutuante usa `floater()` e não cobre a barra de vida.
- Todo controle (atordoar, prender, silenciar, desacelerar) tem sinal visual no alvo.
- Área perigosa é avisada com `addTelegraph()` antes do dano.
- Nenhum painel cobre o centro da tela durante o combate. No desktop, os talentos ficam ancorados à esquerda por isso.
- Flash de tela cheia: no máximo um a cada 3 segundos. Respeite `prefers-reduced-motion` em animação nova.
- Cor nunca é o único sinal: acompanhe com ícone, forma ou texto.

## Tipografia

`Press Start 2P` em títulos e `VT323` no resto. As duas já são carregadas; não adicione outra.

## Sprites

- Silhueta reconhecível de longe: cabeça e ombros grandes, arma exagerada, contorno escuro.
- WebP com fundo transparente, desenhado sem suavização.

| Arquivo | Formato |
|---|---|
| `<id>_8dir.webp` | 1536x192, 8 células de 192, pés em (96,186) |
| `<id>_walk.webp` | células de 128, 6 ou 8 colunas por 8 direções, pés em y=124 |
| `<id>_action.webp` | 12 colunas por 8 direções, células de 128; 0 a 5 ataque, 6 a 11 habilidade |
| `<id>_retrato.webp` | 192x192 |
| `assets/herois/<id>.webp` | 600x600, base do desenho em y=590 |

Ordem das direções nas folhas: S, SE, L, NE, N, NO, O, SO. Os comentários em `sprites reais dos heróis`, no `index.html`, são a referência se algo aqui ficar desatualizado. Altura na seleção: `docs/herois-alturas.md`.

## Conferir

Veja a mudança no navegador em tela cheia e na largura de celular, com uma luta cheia na tela.
