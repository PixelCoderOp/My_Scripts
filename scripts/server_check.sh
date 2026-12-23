#!/bin/bash

VERDE='\033[0;32m'
ROJO='\033[0;31m'
RESET='\033[0m'
AZUL='\033[1;34m'
CIAN='\033[1;36m'
BLANCO='\033[1;37m'
RESET='\033[0m'


disco_usando=$(findmnt -n -o SOURCE / | tr -d '[@]')
espacio=$(df -h | awk '$6 == "/" {print $2, $3, $4}')
usuarios_conectados=$(who)
porcentaje=$(df -h | awk '$6 == "/" {print $5}' | tr -d "%")

servicios=("ssh" "nginx" "apache2" "openvpn" "docker")

clear
echo -e "${AZUL}#----------------------------------------------------------------------------#${RESET}"
echo -e "${AZUL}#                                                                            #${RESET}"
echo -e "${AZUL}#       ${CIAN}  ____                              ____ _               _           ${AZUL}#${RESET}"
echo -e "${AZUL}#       ${CIAN} / ___|  ___ _ ____   _____ _ __   / ___| |__   ___  ___| | __       ${AZUL}#${RESET}"
echo -e "${AZUL}#       ${CIAN} \\___ \\ / _ \\ '__\\ \\ / / _ \\ '__| | |   | '_ \\ / _ \\/ __| |/ /       ${AZUL}#${RESET}"
echo -e "${AZUL}#       ${CIAN}  ___) |  __/ |   \\ V /  __/ |    | |___| | | |  __/ (__|   <        ${AZUL}#${RESET}"
echo -e "${AZUL}#       ${CIAN} |____/ \\___|_|    \\_/ \\___|_|     \\____|_| |_|\\___|\\___|_|\\_\\       ${AZUL}#${RESET}"
echo -e "${AZUL}#                                                                            #${RESET}"
echo -e "${AZUL}#----------------------------------------------------------------------------#${RESET}"
echo -e "${AZUL}#                              ${BLANCO}by PixelCoderOP${AZUL}                               #${RESET}"
echo -e "${AZUL}#----------------------------------------------------------------------------#${RESET}"
echo ""


echo "[*] Disco Actual: $disco_usando"
echo "[*] Espacio [Espacio Usado Disponible] : $espacio"
echo "[*] Usuarios conectados: $usuarios_conectados"
echo "[*] El porcentaje de uso del disco es de $porcentaje%"

if [[ $porcentaje -gt 80 ]]; then
  echo "[*] El porcentaje del disco esta muy elevado, se recomienda liberar espacio"
else
  echo "[*] El disco esta en estado optimo de espacio"
fi

for servicio in "${servicios[@]}"; do
  if systemctl is-active --quiet "$servicio"; then
    echo -e "[${VERDE}+${RESET}] $servicio: Activo"
  else 
    echo -e "[${ROJO}+${RESET}] $servicio: No Activo"
  fi
done
