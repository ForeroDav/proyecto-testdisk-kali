#!/usr/bin/env bash

set -euo pipefail

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
lab_dir="$repo_root/lab-output"
img="$lab_dir/lab-testdisk.img"
corrupt_img="$lab_dir/lab-testdisk-corrupt.img"
notes="$lab_dir/README.txt"

mkdir -p "$lab_dir"

echo "Creando imagen de laboratorio en: $lab_dir"
truncate -s 64M "$img"

printf 'label: dos\nunit: sectors\n\n1MiB,24MiB,L\n25MiB,24MiB,L\n' | sfdisk "$img" >/dev/null

# Formatea dos particiones ext4 dentro de la imagen usando offsets.
mkfs.ext4 -F -L LABDATA1 -E offset=$((2048 * 512)) "$img" 24M >/dev/null
mkfs.ext4 -F -L LABDATA2 -E offset=$((51200 * 512)) "$img" 24M >/dev/null

cp "$img" "$corrupt_img"

# Simula la perdida de la tabla de particiones sin tocar un disco real.
dd if=/dev/zero of="$corrupt_img" bs=512 count=2048 conv=notrunc status=none

cat > "$notes" <<EOF
Laboratorio generado correctamente.

Archivos:
- $img
- $corrupt_img

Uso sugerido:
1. Revisar la imagen sana:
   testdisk /list "$img"
2. Revisar la imagen corrupta:
   testdisk /list "$corrupt_img"
3. Abrir TestDisk sobre la imagen corrupta:
   testdisk "$corrupt_img"

Objetivo:
Detectar con TestDisk que la imagen original contiene dos particiones Linux
y que la imagen corrupta requiere analisis para recuperar la tabla.
EOF

echo "Imagen sana:"
testdisk /list "$img"
echo
echo "Imagen corrupta:"
testdisk /list "$corrupt_img"
echo
echo "Laboratorio listo. Revise: $notes"
