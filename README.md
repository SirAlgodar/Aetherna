# Aetherna Nexus — Conflito dos Reinos

MOBA pixel art 16/32-bit jogável no navegador, atualmente em **beta fechado**.

- **Beta (restrito):** https://siralgodar.itch.io/aetherna
- **Versão atual:** `beta-0.1.3`

## O jogo

- Mapa **O Santuário Eterno**: 3 lanes, jungle, rio com pontes, torres, inibidores e Cristal do Núcleo.
- **Sem loja de itens** — progressão apenas por talentos nos níveis 1, 4, 7, 10, 13, 16 e 20. No nível 10, escolha entre duas Ultimates.
- 8 heróis jogáveis no beta: Kaelen, Nyxara, Lyra, Riona, Seraphina, Sylas, Thrund e Vex — cada um com passivo, Q/W/E/R e talentos próprios.
- Névoa de guerra, arbustos e sentinelas (traço das suportes Lyra e Seraphina).
- Partidas contra bots com duração alvo de ~12–15 minutos.
- Contas e registro individual de partidas via Supabase (autenticação + histórico por jogador).

## Controles

### Desktop
- **Clique direito:** mover / atacar alvo
- **Q / W / E / R:** habilidades (miradas no cursor)
- **B:** recall
- **1 / 2:** escolher talento
- **4:** plantar sentinela (apenas Lyra e Seraphina)

### Mobile
- Analógico virtual no canto inferior esquerdo
- Botões de ataque e habilidades no canto inferior direito (segurar e arrastar para mirar)
- Paisagem em tela cheia

## Estrutura

- `index.html` — jogo completo (HTML/CSS/JS)
- `assets/` — sprites dos heróis, atlas do mapa e ponteiros do mouse
- `docs/supabase_schema.sql` — schema do banco (perfis e partidas, com RLS)
- `CLAUDE.md` e `.claude/skills/` — instruções e skills para agentes de código (`AGENTS.md` e `.agents/skills` são symlinks)

## Rodar localmente

Sirva a pasta com qualquer servidor estático e abra no navegador:

```bash
python3 -m http.server 8000
# http://localhost:8000
```

> Contas/histórico dependem do projeto Supabase configurado no cliente
> (chave publishable, segura com RLS). Sem acesso ao servidor do beta,
> a entrada exige conexão — não há modo sem conta.

## Publicar no itch.io

```bash
sh .claude/skills/empacotar-itch/scripts/empacotar.sh
```

O comando gera em `dist/` um zip só com o que o jogo carrega. Envie esse arquivo na página de edição do jogo no itch.io.

## Histórico de versões do beta

- **beta-0.1** — contas e histórico no Supabase, entrada limpa, sem conta sem jogo.
- **beta-0.1.1** — resolução real da tela (fim do render 480×270 esticado) e hitbox borda a borda nas estruturas.
- **beta-0.1.2** — correção do glitch de movimentação, monstros da jungle independentes, sentinela apenas para Lyra/Seraphina, alcance das torres −30%.
- **beta-0.1.3** — ponteiros de mouse próprios do jogo, com estados por contexto.
