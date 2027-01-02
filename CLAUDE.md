# Aetherna Nexus

MOBA pixel art para navegador, em beta fechado no itch.io. Este arquivo orienta agentes de código; a apresentação do jogo está no `README.md`.

## Estrutura

- `index.html`: o jogo inteiro (HTML, CSS e JS), sem build e sem dependências.
- `assets/sprites`, `assets/cursores`, `assets/voz`, `assets/musica`, `assets/herois`, `assets/herois-idle`: imagens e locução carregadas em tempo de execução.
- `assets/polish`: originais dos atlas, que já estão embutidos no `index.html` como data URI. O jogo não lê esta pasta.
- `docs/*.sql`: schemas do Supabase (contas, partidas e relatos de bug).
- `.claude/skills`: skills do projeto.

## Rodar

```bash
python3 -m http.server 8000 --bind 127.0.0.1
```

Abra `http://localhost:8000`. Entrar em uma partida exige conta e conexão com o Supabase.

## Trabalhar no `index.html`

- O arquivo passa de 11 mil linhas e tem data URIs enormes. Procure com `grep -n ... | cut -c1-200` e leia só o trecho necessário.
- O código é ES5 em escopo global (`var`, `function`), com comentários em português. Siga esse estilo.
- As seções são marcadas com `/* ---------------- nome ---------------- */`.
- `window.__aeterna` expõe funções do jogo para depuração e testes.
- Não há testes automatizados. Confira as mudanças no navegador, inclusive no Safari e no celular quando mexer em áudio, toque ou desenho.
- Mudança visual não deve alterar dano, tempo de jogo nem hitbox.

## Regras do jogo

- Não há loja de itens. O herói cresce só por talentos: 2 opções em cada um dos níveis 1, 4, 7, 10, 13, 16 e 20. A Ultimate destrava no 10.
- O código é a fonte de verdade. Existem documentos de design fora do repositório que descrevem outro estado do jogo (5v5, mais eventos, outros números). Onde divergirem, vale o código, e mudar uma regra exige pedido explícito.
- Esses documentos citam Godot, Phaser e Colyseus. Não migre a stack nem adicione dependências por causa deles.
- Para liberar um herói, use a skill `liberar-heroi`. Para mudança visual, a `identidade-visual`.

## Segurança

- O repositório é público. Nunca coloque nele senhas, tokens ou a chave `service_role` do Supabase.
- A chave `sb_publishable_...` do cliente é pública por definição; quem protege os dados são as políticas RLS em `docs/`.

## Publicar

- O jogo vai para o itch.io como um zip enviado à mão. Gere-o com a skill `empacotar-itch`.
- `.gitattributes` define o que entra no pacote. Tudo na raiz fica fora por padrão, então arquivos de desenvolvimento novos não exigem ajuste. Se o jogo passar a carregar algo fora de `index.html` e `assets/`, libere ali.
- `GAME_VERSION`, no `index.html`, identifica a versão publicada e deve mudar a cada publicação. O mesmo texto aparece nos dois elementos `.auth-version`; atualize os três juntos.

## Harness de agentes

Edite sempre o arquivo real; os outros são symlinks para ele.

| Arquivo real | Symlink |
|---|---|
| `CLAUDE.md` | `AGENTS.md` |
| `.claude/skills` | `.agents/skills` |

No Windows, o Git só cria os symlinks com o Modo de Desenvolvedor ativo e `core.symlinks=true`.
