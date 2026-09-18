#!/bin/sh
set -eu
command -v pactl >/dev/null 2>&1 || {
    echo "Erro: pactl não encontrado."
    exit 1
}
ids=$(pactl list sink-inputs short | awk '{print $1}')
if [ -z "$ids" ]; then
    echo "Nenhum stream de áudio encontrado."
    exit 0
fi
for id in $ids; do
    echo "Desmutando sink-input $id..."
    pactl set-sink-input-mute "$id" 0
done