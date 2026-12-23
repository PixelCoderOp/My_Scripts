backup.md
backup.sh

Script para crear copias de seguridad comprimidas de cualquier carpeta, con nombre dinámico según fecha y hora.

Qué hace
Recibe una ruta de carpeta como argumento
Valida que se haya pasado un argumento y que la carpeta exista
Crea un archivo .tar.gz con el nombre de la carpeta, fecha y hora exactas
Evita el warning de tar sobre rutas absolutas, comprimiendo desde el directorio padre
Requisitos

Bash, y los comandos tar, dirname, basename y date (vienen por defecto en la mayoría de distros Linux)

Uso

chmod +x ./backup.sh
./backup.sh [RUTA DE LA CARPETA]

Ejemplo:

./backup.sh ~/Documentos

Si no se pasa ninguna ruta, o la ruta no existe, el script avisa y se detiene sin hacer nada.

Ejemplo de salida

[-] Uso ./backup.sh [RUTA DE LA CARPETA]

[X] La carpeta no existe, intenta colocar la ruta correcta

[+] Copia de seguridad creada: backup_home_xploit_Documentos_2026-12-22_14-30-05.tar.gz

Notas

El backup se guarda en la carpeta donde se ejecuta el script, no en una ubicación fija.
