#!/bin/sh
# Gera dist/aetherna-<versao>-<commit>.zip com o que o jogo precisa no itch.io.
# Uso: empacotar.sh [branch, tag ou commit]   (padrão: HEAD)
set -eu

erro() { echo "ERRO: $*" >&2; exit 1; }

raiz=$(git rev-parse --show-toplevel) || erro "rode dentro do repositório"
cd "$raiz"

ref=${1:-HEAD}
commit=$(git rev-parse --verify --quiet --short "$ref^{commit}") || erro "referência não encontrada: $ref"

# git archive só vê commits: mudança pendente ficaria fora sem aviso
if [ "$ref" = HEAD ] && [ -n "$(git status --porcelain -- index.html assets .gitattributes)" ]; then
  erro "há mudanças não commitadas no jogo; faça o commit antes de empacotar"
fi

versao=$(git show "$commit:index.html" | sed -n 's/^var GAME_VERSION = "\([A-Za-z0-9._-]*\)";.*/\1/p')
[ -n "$versao" ] || erro "GAME_VERSION não encontrada no index.html"

arquivos=$(git archive --format=tar "$commit" | tar -tf - | grep -v '/$')

echo "$arquivos" | grep -qx 'index.html' || erro "index.html não está na raiz do pacote"

extras=$(echo "$arquivos" | grep -vE '^(index\.html$|assets/)' || true)
[ -z "$extras" ] || erro "arquivos que não são do jogo entrariam no pacote (veja .gitattributes):
$extras"

pastas=$(git show "$commit:index.html" | grep -oE 'assets/[A-Za-z0-9_-]+/' | sort -u)
for pasta in $pastas; do
  echo "$arquivos" | grep -q "^$pasta" || erro "o jogo usa $pasta, mas a pasta não está no pacote"
done

mkdir -p dist
zip="dist/aetherna-$versao-$commit.zip"
git archive --format=zip -9 -o "$zip" "$commit"

echo "Pacote:   $raiz/$zip"
echo "Versão:   $versao (commit $commit)"
echo "Arquivos: $(echo "$arquivos" | wc -l | tr -d ' ')"
echo "Tamanho:  $(du -h "$zip" | cut -f1 | tr -d ' ')"
