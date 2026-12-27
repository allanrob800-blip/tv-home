#!/usr/bin/env bash
# Assemble les photos de fond d'écran du thème Horizon : une boucle de 60 s, fondu entre chaque photo.
# Usage : webos/build-wallpaper.sh photo1.jpg photo2.jpg ...   (5 photos conseillées, environ 2 minutes)
# Le voile sombre (texte lisible) est intégré à l'image. Limites de Clean Your TV : 60 s, 12 Mo en 4K, 4 Mo en 1080p.
set -euo pipefail
[ $# -ge 2 ] || { echo "Donne au moins 2 photos." >&2; exit 1; }
out="$(cd "$(dirname "$0")" && pwd)/horizon/assets"
total=60; fade=0.8; fps=25; n=$#
slot=$(awk "BEGIN{print $total/$n}")
tmp=$(mktemp -d); trap 'rm -rf "$tmp"' EXIT

# La 4K n'est produite que si TOUTES les photos ont assez de pixels : on n'agrandit jamais une photo.
uhd=1
for f in "$@"; do
  IFS=x read -r w h < <(ffprobe -v error -select_streams v:0 -show_entries stream=width,height -of csv=p=0:s=x "$f")
  { [ "$w" -ge 1920 ] && [ "$h" -ge 1080 ]; } || { echo "Trop petite (minimum 1920x1080) : $f" >&2; exit 1; }
  { [ "$w" -ge 3840 ] && [ "$h" -ge 2160 ]; } || uhd=0
done

encode() { # largeur hauteur débit_max niveau limite_octets sortie
  local w=$1 h=$2 rate=$3 level=$4 limit=$5 dest=$6 crf size i=0 f args=() graph="" prev
  for f in "${photos[@]}"; do
    ffmpeg -y -v error -i "$f" -vf "scale=$w:$h:force_original_aspect_ratio=increase:flags=lanczos,crop=$w:$h,format=gbrp,geq=r='r(X,Y)*$veil':g='g(X,Y)*$veil':b='b(X,Y)*$veil'" -frames:v 1 "$tmp/$h-$i.png"
    i=$((i+1))
  done
  # La première photo est répétée à la fin : la boucle repart sans saut.
  for ((i=0;i<=n;i++)); do args+=(-loop 1 -framerate $fps -t "$(awk "BEGIN{print $slot+$fade}")" -i "$tmp/$h-$((i%n)).png"); done
  prev="[0:v]"
  for ((i=1;i<=n;i++)); do
    graph+="${prev}[$i:v]xfade=transition=fade:duration=$fade:offset=$(awk "BEGIN{print $i*$slot-$fade}")[v$i];"; prev="[v$i]"
  done
  # Meilleure qualité d'abord, puis on baisse seulement si la limite de taille est dépassée.
  for crf in 26 28 30 32; do
    ffmpeg -y -v error "${args[@]}" -filter_complex "${graph}${prev}trim=duration=$total,format=yuv420p[v]" -map "[v]" -an \
      -c:v libx264 -preset veryfast -crf $crf -maxrate "$rate" -bufsize "$rate" -profile:v high -level:v "$level" \
      -g $((fps*total)) -sc_threshold 0 -movflags +faststart "$tmp/$h.mp4"
    size=$(wc -c < "$tmp/$h.mp4")
    if [ "$size" -le "$limit" ]; then echo "${h}p : qualité $crf, $size octets"; mv "$tmp/$h.mp4" "$dest"; return; fi
  done
  echo "Vidéo ${h}p trop lourde : utilise moins de photos." >&2; exit 1
}
photos=("$@")
# Haut (heure) et bas (dock) assombris, centre intact.
veil="(1-0.5*pow(max(0\,1-Y/(0.30*H))\,1.2)-0.42*pow(max(0\,(Y/H-0.52)/0.48)\,1.2))"
encode 1920 1080 15M 4.1 4194304 "$out/wallpaper-1080p.mp4"
cp "$tmp/1080-0.png" "$tmp/poster.png"
if [ $uhd = 1 ]; then encode 3840 2160 40M 5.1 12582912 "$out/wallpaper-4k.mp4"; else rm -f "$out/wallpaper-4k.mp4"; echo "Photos inférieures à 4K : vidéo 1080p uniquement."; fi
ffmpeg -y -v error -i "$tmp/poster.png" -q:v 3 "$out/wallpaper.jpg"
ls -la "$out"
