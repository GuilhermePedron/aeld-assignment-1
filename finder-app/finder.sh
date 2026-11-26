#!/bin/sh

if [ $# -lt 2 ]; then
    echo "Erro: faltam argumentos."
    echo "Uso: $0 <filesdir> <searchstr>"
    exit 1
fi

filesdir=$1
searchstr=$2

if [ ! -d "$filesdir" ]; then
    echo "Erro: '$filesdir' não é um diretório."
    exit 1
fi

numfiles=$(find "$filesdir" -type f | wc -l)

nummatches=$(grep -r -- "$searchstr" "$filesdir" | wc -l)

echo "The number of files are ${numfiles} and the number of matching lines are ${nummatches}"