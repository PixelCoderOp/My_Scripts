#!/bin/bash

# Colores
MORADO='\033[1;35m'
MORADO_OSCURO='\033[0;35m'
BLANCO='\033[1;37m'
GRIS='\033[0;37m'
RESET='\033[0m'
carpeta=$1


clear
echo -e "${MORADO_OSCURO}┌────────────────────────────────────────────────────────────────────┐${RESET}"
echo -e "${MORADO_OSCURO}│                                                                    │${RESET}"
echo -e "${MORADO_OSCURO}│  ${MORADO}██████╗  █████╗  ██████╗██╗  ██╗██╗   ██╗██████╗     ${BLANCO}███████╗██╗  ██╗${MORADO_OSCURO} │${RESET}"
echo -e "${MORADO_OSCURO}│  ${MORADO}██╔══██╗██╔══██╗██╔════╝██║ ██╔╝██║   ██║██╔══██╗    ${BLANCO}██╔════╝██║  ██║${MORADO_OSCURO} │${RESET}"
echo -e "${MORADO_OSCURO}│  ${MORADO}██████╔╝███████║██║     █████╔╝ ██║   ██║██████╔╝    ${BLANCO}███████╗███████║${MORADO_OSCURO} │${RESET}"
echo -e "${MORADO_OSCURO}│  ${MORADO}██╔══██╗██╔══██║██║     ██╔═██╗ ██║   ██║██╔═══╝     ${BLANCO}╚════██║██╔══██║${MORADO_OSCURO} │${RESET}"
echo -e "${MORADO_OSCURO}│  ${MORADO}██████╔╝██║  ██║╚██████╗██║  ██╗╚██████╔╝██║     ${MORADO}██╗ ${BLANCO}███████║██║  ██║${MORADO_OSCURO} │${RESET}"
echo -e "${MORADO_OSCURO}│  ${MORADO}╚═════╝ ╚═╝  ╚═╝ ╚═════╝╚═╝  ╚═╝ ╚═════╝ ╚═╝     ${MORADO}╚═╝ ${BLANCO}╚══════╝╚═╝  ╚═╝${MORADO_OSCURO} │${RESET}"
echo -e "${MORADO_OSCURO}│                                                                    │${RESET}"
echo -e "${MORADO_OSCURO}└────────────────────────────────────────────────────────────────────┘${RESET}"
echo -e " ${MORADO}[*]${GRIS} Script By- ${BLANCO}PixelCoderOP${RESET}"
echo ""

if [[ -z "$carpeta" ]];then
  echo "[-] Uso $0 [RUTA DE LA CARPETA]"
  exit 1
fi

if [[ ! -d "$carpeta" ]];then
  echo "[X] La carpeta no existe, intenta colocar la ruta correcta"
  exit 1
else
    nombre=$(echo "$carpeta" | tr '/' '_')
    archivo="backup_${nombre}_$(date +%Y-%m-%d_%H-%M-%S).tar.gz"

    directorio_padre=$(dirname "$carpeta")
    nombre_carpeta=$(basename "$carpeta")

    tar -czvf "$archivo" -C "$directorio_padre" "$nombre_carpeta"
    echo "[+] Copia de seguridad creada: $archivo"
fi
