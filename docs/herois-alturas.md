# Alturas dos heróis — tela de seleção

Altura relativa de cada campeão jogável na tela de seleção, aplicada no
código em `HERO_HEIGHT_SCALE` (`index.html`) via variável CSS
`--hero-scale` na arte central (`.hero-art`).

Regras:

- **1.00 = humano de referência** (Kaelen/Seraphina). A arte de referência
  ocupa 88% da área central; a altura exibida de cada herói é
  `escala × 88%`.
- **A base de todos encosta no mesmo y** (pedestal): só o topo muda.
  As artes em `assets/herois/*.webp` têm canvas 600×600 com a base do
  conteúdo em y=590 e altura de conteúdo ~520px (normalizadas na
  beta-0.1.22); a escala daqui é aplicada por cima, sem distorcer.
- Nenhuma arte pode ser cortada pelo rodapé/botões: a área central tem
  respiro inferior (`padding-bottom`) e o maior herói (Thrund, 1.08 →
  ~95% da área) ainda cabe inteiro.

| Herói | Escala | Altura exibida* | Motivo |
|---|---|---|---|
| Kaelen, o Porta-Luz | 1.00 | 88% | humano de referência, postura firme de tanque |
| Nyxara, Tecelã das Sombras | 0.97 | ~85% | assassina leve e furtiva, ligeiramente mais baixa |
| Lyra, Cantora das Estrelas | 0.95 | ~84% | suporte delicada, a mais baixa dos humanos |
| Riona, Arqueira do Vento | 0.98 | ~86% | ágil e esguia, quase a referência |
| Seraphina, Inquisidora Sagrada | 1.00 | 88% | humana de referência, porte imponente |
| Sylas, o Mestre das Correntes | 1.02 | ~90% | ex-gladiador alto e musculoso |
| Thrund, Quebra-Montes | 1.08 | ~95% | golem ancestral de pedra, o maior do elenco |
| Vex, a Artífice do Caos | 0.72 | ~63% | gnoma inventora, bem mais baixa que os humanos |

\* % da altura da área central da seleção (antes do respiro inferior).

Ao liberar novos heróis jogáveis (Borug, Draven, Elowen, Gromm, Malakai,
Nix, Orochi), definir a escala aqui e em `HERO_HEIGHT_SCALE` seguindo a
lore: criaturas grandes acima de 1.00, pequenas abaixo, humanos perto de
1.00 — sempre conferindo se a arte cabe sem cortar e com a base no mesmo y.

Histórico: criado na beta-0.1.23 a pedido do Gabriel (a Vex estava com a
mesma altura dos humanos e a proporção parecia estranha).
