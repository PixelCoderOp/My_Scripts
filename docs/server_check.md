Script de healthcheck rápido para sistemas Linux: revisa disco, usuarios conectados y estado de servicios comunes.

Qué hace
Muestra la partición montada en / y su espacio (total, usado, disponible)
Calcula el % de uso del disco y alerta si supera el 80%
Lista los usuarios conectados actualmente
Verifica si estos servicios están activos: ssh, nginx, apache2, openvpn, docker
Requisitos

Bash, y los comandos findmnt, df, who y systemctl (vienen por defecto en la mayoría de distros Linux)

Uso

chmod +x ./server_check.sh
./server_check.sh

No recibe argumentos, se ejecuta directo y muestra el reporte completo.

Ejemplo de salida

[*] Disco Actual: /dev/sda1

[*] Espacio [Espacio Usado Disponible] : 110G 42G 67G

[*] Usuarios conectados: xploit seat0 ...

[*] El porcentaje de uso del disco es de 39%

[*] El disco esta en estado optimo de espacio

[+] ssh: Activo

[-] nginx: No Activo
