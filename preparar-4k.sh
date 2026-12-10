#!/usr/bin/env bash
# Gera as versões 4K (2160p) e 1080p de um vídeo para o site.
# Uso:  ./preparar-4k.sh original.mp4 video-praia
# Resultado: video-praia-4k.mp4 (4K) e video-praia-1080.mp4 (1080p). Requer ffmpeg.
set -e
IN="$1"; BASE="$2"
[ -f "$IN" ] && [ -n "$BASE" ] || { echo "Uso: $0 original.mp4 nome-base"; exit 1; }
W=$(ffprobe -v error -select_streams v:0 -show_entries stream=width -of csv=p=0 "$IN")
echo "Largura do original: ${W}px"
if [ "$W" -ge 3840 ]; then
  ffmpeg -y -i "$IN" -vf "scale=3840:-2:flags=lanczos" -c:v libx264 -crf 20 -preset slow -pix_fmt yuv420p -c:a aac -b:a 160k -movflags +faststart "${BASE}-4k.mp4"
  echo "Criado ${BASE}-4k.mp4"
else
  echo "AVISO: o original tem só ${W}px. Ampliar para 4K deixa o arquivo gigante sem ganhar nitidez."
  echo "Para 4K de verdade, exporte o vídeo em 3840x2160 na ferramenta que gerou o vídeo."
fi
if [ "$W" -ge 1920 ]; then
  ffmpeg -y -i "$IN" -vf "scale=1920:-2:flags=lanczos" -c:v libx264 -crf 22 -preset slow -pix_fmt yuv420p -c:a aac -b:a 128k -movflags +faststart "${BASE}-1080.mp4"
  echo "Criado ${BASE}-1080.mp4"
fi
