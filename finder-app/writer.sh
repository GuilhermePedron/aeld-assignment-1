#!/bin/sh

if [ $# -lt 2 ]; then
    echo "Erro: faltam argumentos."
    echo "Uso: $0 <writefile> <writestr>"
    exit 1
fi

writefile=$1
writestr=$2

writedir=$(dirname "$writefile")
if ! mkdir -p "$writedir"; then
    echo "Erro: não foi possível criar o diretório '$writedir'."
    exit 1
fi

if ! echo "$writestr" > "$writefile"; then
    echo "Erro: não foi possível criar o arquivo '$writefile'."
    exit 1
fi