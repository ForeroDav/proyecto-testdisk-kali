#!/usr/bin/env bash

set -euo pipefail

echo "Verificando entorno..."

if [[ -f /etc/os-release ]]; then
    . /etc/os-release
    echo "Sistema detectado: ${PRETTY_NAME:-desconocido}"
else
    echo "No fue posible identificar el sistema operativo."
fi

if command -v testdisk >/dev/null 2>&1; then
    echo "TestDisk esta instalado."
    echo "Ruta: $(command -v testdisk)"
else
    echo "TestDisk no esta instalado o no esta en PATH."
    echo "En Kali Linux puede instalarlo con:"
    echo "sudo apt update && sudo apt install testdisk"
    exit 1
fi

echo "Version detectada:"
testdisk /version 2>/dev/null || true
