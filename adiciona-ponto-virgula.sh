#!/bin/bash
arquivo_entrada="$1"
arquivo_saida="$2"
awk '{ sub(/\r$/, ""); print $0 ";" }' "$arquivo_entrada" > "$arquivo_saida"
