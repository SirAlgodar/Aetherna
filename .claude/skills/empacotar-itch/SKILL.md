---
name: empacotar-itch
description: Gera o zip do Aetherna para publicar no itch.io, só com o que o jogo carrega e sem docs, skills ou outros arquivos de desenvolvimento. Use quando pedirem para empacotar, gerar o zip, preparar a release ou publicar o jogo no itch.io.
---

# Empacotar para o itch.io

1. Na raiz do repositório, rode:

   ```bash
   sh .claude/skills/empacotar-itch/scripts/empacotar.sh
   ```

   Sem argumento, empacota o commit atual (`HEAD`). Para outra versão, passe um branch, tag ou commit: `empacotar.sh origin/main`.

2. Se o script falhar, corrija a causa que ele indicar. Não monte o zip à mão para contornar a verificação.

3. Informe à pessoa o caminho do zip, a versão, o commit e o tamanho. Avise se:
   - o commit empacotado não for o de `origin/main`;
   - a `GAME_VERSION` for igual à da última publicação. Pergunte se deve mudar, sem alterá-la por conta própria.

4. O envio é manual: na página de edição do jogo no itch.io, a pessoa troca o zip e mantém marcada a opção de jogar no navegador. Não envie nada por ela.

## Como funciona

O pacote vem de `git archive`, então só entra o que está commitado. A lista do que entra fica em `.gitattributes`, na raiz, e vale também para o "Download ZIP" do GitHub. A diferença é que o zip do GitHub põe tudo dentro de uma pasta, e o do script deixa o `index.html` na raiz.

O script confere se só há `index.html` e `assets/` no pacote e se todas as pastas de `assets/` citadas no `index.html` foram incluídas.
