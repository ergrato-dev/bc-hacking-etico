# 📖 Glosario de Linux - Semana 03

## A

### Absolute Path

**Definición:** Ruta completa desde la raíz del sistema.  
**Contexto:** Siempre empieza con `/`.  
**Ejemplo:** `/home/kali/Documents/archivo.txt`

### alias

**Definición:** Atajo para comandos largos o frecuentes.  
**Contexto:** Definido en `.bashrc` o `.zshrc`.  
**Ejemplo:** `alias ll='ls -la'`

### apt

**Definición:** Advanced Package Tool - gestor de paquetes Debian.  
**Contexto:** Instalar, actualizar y eliminar software.  
**Ejemplo:** `sudo apt install nmap`

### awk

**Definición:** Lenguaje de procesamiento de texto y patrones.  
**Contexto:** Extraer y manipular columnas de datos.  
**Ejemplo:** `awk -F: '{print $1}' /etc/passwd`

---

## B

### Bash

**Definición:** Bourne Again Shell - shell por defecto en Linux.  
**Contexto:** Intérprete de comandos más común.  
**Ejemplo:** `#!/bin/bash`

### Binary

**Definición:** Archivo ejecutable compilado.  
**Contexto:** Programas en `/bin`, `/usr/bin`, `/sbin`.  
**Ejemplo:** `/bin/ls`, `/usr/bin/nmap`

### Boot

**Definición:** Proceso de arranque del sistema.  
**Contexto:** Archivos de arranque en `/boot`.  
**Ejemplo:** Kernel, GRUB, initramfs

---

## C

### cat

**Definición:** Concatenar y mostrar contenido de archivos.  
**Contexto:** Uno de los comandos más básicos.  
**Ejemplo:** `cat /etc/passwd`

### chmod

**Definición:** Change mode - cambiar permisos de archivos.  
**Contexto:** Permisos rwx para usuario, grupo, otros.  
**Ejemplo:** `chmod 755 script.sh`

### chown

**Definición:** Change owner - cambiar propietario de archivos.  
**Contexto:** Requiere privilegios de root.  
**Ejemplo:** `sudo chown root:root archivo`

### cron

**Definición:** Demonio para ejecutar tareas programadas.  
**Contexto:** Configurado en crontabs y `/etc/cron.*`.  
**Ejemplo:** `0 3 * * * /script.sh` (ejecutar a las 3 AM)

### crontab

**Definición:** Archivo de configuración de cron por usuario.  
**Contexto:** Editar con `crontab -e`.  
**Ejemplo:** `* * * * *` (minuto hora día mes día_semana)

---

## D

### Daemon

**Definición:** Proceso que corre en segundo plano.  
**Contexto:** Servicios del sistema (sshd, httpd, etc.).  
**Ejemplo:** El proceso `sshd` es un daemon

### df

**Definición:** Disk free - mostrar espacio en disco.  
**Contexto:** Ver uso de filesystems montados.  
**Ejemplo:** `df -h`

### Directory

**Definición:** Carpeta que contiene archivos u otros directorios.  
**Contexto:** Representado por `d` en `ls -l`.  
**Ejemplo:** `/home/kali`

---

## E

### echo

**Definición:** Imprimir texto en la salida estándar.  
**Contexto:** Mostrar variables, crear archivos.  
**Ejemplo:** `echo "Hola mundo"`

### Environment Variable

**Definición:** Variable disponible para todos los procesos.  
**Contexto:** Configuración del entorno del usuario.  
**Ejemplo:** `$HOME`, `$PATH`, `$USER`

### etc

**Definición:** Directorio de configuración del sistema.  
**Contexto:** Etcetera - archivos de configuración.  
**Ejemplo:** `/etc/passwd`, `/etc/shadow`

---

## F

### File Descriptor

**Definición:** Número que identifica un archivo abierto.  
**Contexto:** 0=stdin, 1=stdout, 2=stderr.  
**Ejemplo:** `2>/dev/null` (redirigir errores)

### find

**Definición:** Buscar archivos en el sistema de archivos.  
**Contexto:** Búsqueda por nombre, permisos, tiempo, etc.  
**Ejemplo:** `find / -perm -4000 -type f`

### FHS

**Definición:** Filesystem Hierarchy Standard.  
**Contexto:** Estándar de estructura de directorios Linux.  
**Ejemplo:** Define qué va en /bin, /etc, /var, etc.

---

## G

### grep

**Definición:** Global Regular Expression Print - buscar patrones.  
**Contexto:** Filtrar líneas que coinciden con un patrón.  
**Ejemplo:** `grep "error" /var/log/syslog`

### Group

**Definición:** Conjunto de usuarios con permisos compartidos.  
**Contexto:** Definidos en `/etc/group`.  
**Ejemplo:** `sudo`, `www-data`, `docker`

### GRUB

**Definición:** Grand Unified Bootloader.  
**Contexto:** Gestor de arranque de Linux.  
**Ejemplo:** Permite elegir kernel/sistema al iniciar

---

## H

### Hard Link

**Definición:** Enlace directo a un inodo.  
**Contexto:** Mismo archivo con múltiples nombres.  
**Ejemplo:** `ln archivo hardlink`

### Home Directory

**Definición:** Directorio personal del usuario.  
**Contexto:** Ubicado en `/home/usuario` o `~`.  
**Ejemplo:** `/home/kali`

---

## I

### Inode

**Definición:** Index node - estructura de datos del filesystem.  
**Contexto:** Contiene metadatos del archivo (permisos, owner, etc.).  
**Ejemplo:** `ls -i` muestra números de inodo

---

## K

### Kernel

**Definición:** Núcleo del sistema operativo.  
**Contexto:** Gestiona hardware, procesos, memoria.  
**Ejemplo:** `uname -r` muestra versión del kernel

### kill

**Definición:** Enviar señales a procesos.  
**Contexto:** Terminar o controlar procesos.  
**Ejemplo:** `kill -9 PID` (matar forzosamente)

---

## L

### ln

**Definición:** Crear enlaces (links) a archivos.  
**Contexto:** Hard links o symbolic links (-s).  
**Ejemplo:** `ln -s /ruta/original enlace`

### Log

**Definición:** Archivo de registro de eventos.  
**Contexto:** Ubicados en `/var/log/`.  
**Ejemplo:** `/var/log/auth.log`

---

## M

### man

**Definición:** Manual del sistema.  
**Contexto:** Documentación de comandos.  
**Ejemplo:** `man chmod`

### Mount

**Definición:** Conectar un filesystem al árbol de directorios.  
**Contexto:** Hacer accesible un disco/partición.  
**Ejemplo:** `mount /dev/sdb1 /mnt`

---

## P

### PATH

**Definición:** Variable con directorios de ejecutables.  
**Contexto:** El shell busca comandos en estos directorios.  
**Ejemplo:** `echo $PATH`

### Permission

**Definición:** Derechos de acceso a un archivo.  
**Contexto:** Read (r), Write (w), Execute (x).  
**Ejemplo:** `rwxr-xr-x` = 755

### PID

**Definición:** Process ID - identificador único de proceso.  
**Contexto:** Cada proceso tiene un PID único.  
**Ejemplo:** `ps aux` muestra PIDs

### Pipe

**Definición:** Conectar salida de un comando a entrada de otro.  
**Contexto:** Símbolo `|`.  
**Ejemplo:** `cat file | grep pattern`

### Process

**Definición:** Programa en ejecución.  
**Contexto:** Tiene PID, memoria, estado.  
**Ejemplo:** Ver con `ps aux` o `top`

---

## R

### Redirection

**Definición:** Dirigir entrada/salida a archivos.  
**Contexto:** `>` escribir, `>>` agregar, `<` leer.  
**Ejemplo:** `comando > archivo.txt`

### Relative Path

**Definición:** Ruta relativa al directorio actual.  
**Contexto:** No empieza con `/`.  
**Ejemplo:** `./script.sh`, `../archivo.txt`

### Root

**Definición:** Usuario administrador (UID 0) o directorio raíz (/).  
**Contexto:** Tiene todos los permisos.  
**Ejemplo:** `sudo su -` para ser root

---

## S

### sed

**Definición:** Stream Editor - editor de flujo.  
**Contexto:** Transformar texto línea por línea.  
**Ejemplo:** `sed 's/viejo/nuevo/g' archivo`

### SGID

**Definición:** Set Group ID - permiso especial.  
**Contexto:** Ejecuta con permisos del grupo propietario.  
**Ejemplo:** Bit s en permisos de grupo

### Shell

**Definición:** Intérprete de comandos.  
**Contexto:** bash, zsh, sh, fish.  
**Ejemplo:** `echo $SHELL`

### Shebang

**Definición:** Primera línea de script que indica intérprete.  
**Contexto:** Empieza con `#!`.  
**Ejemplo:** `#!/bin/bash`

### Sticky Bit

**Definición:** Permiso especial en directorios.  
**Contexto:** Solo el propietario puede borrar sus archivos.  
**Ejemplo:** `/tmp` tiene sticky bit (1777)

### SUID

**Definición:** Set User ID - permiso especial.  
**Contexto:** Ejecuta con permisos del propietario.  
**Ejemplo:** `/usr/bin/passwd` tiene SUID

### Symbolic Link

**Definición:** Enlace simbólico - apunta a una ruta.  
**Contexto:** Como acceso directo en Windows.  
**Ejemplo:** `ln -s /var/log logs`

### systemctl

**Definición:** Controlar el sistema y servicios (systemd).  
**Contexto:** Iniciar, detener, habilitar servicios.  
**Ejemplo:** `systemctl start ssh`

---

## T

### tar

**Definición:** Tape Archive - empaquetar archivos.  
**Contexto:** Crear/extraer archivos .tar.  
**Ejemplo:** `tar -xvf archivo.tar`

### tee

**Definición:** Bifurcar salida a archivo y stdout.  
**Contexto:** Ver y guardar al mismo tiempo.  
**Ejemplo:** `comando | tee archivo.txt`

### TTY

**Definición:** Teletypewriter - terminal.  
**Contexto:** Sesión de terminal del usuario.  
**Ejemplo:** `tty` muestra el dispositivo

---

## U

### UID

**Definición:** User ID - identificador numérico de usuario.  
**Contexto:** root tiene UID 0.  
**Ejemplo:** `id -u` muestra tu UID

### umask

**Definición:** User file creation mask.  
**Contexto:** Define permisos por defecto de nuevos archivos.  
**Ejemplo:** `umask 022` = archivos con 644

---

## V

### Variable

**Definición:** Almacena valores en el shell.  
**Contexto:** Acceder con `$NOMBRE`.  
**Ejemplo:** `NOMBRE="valor"; echo $NOMBRE`

---

## W

### which

**Definición:** Mostrar ruta de un comando.  
**Contexto:** Encontrar ubicación de ejecutables.  
**Ejemplo:** `which python`

### whoami

**Definición:** Mostrar usuario actual.  
**Contexto:** Verificar identidad.  
**Ejemplo:** `whoami` → `kali`

---

## Referencia Rápida de Permisos

| Octal | Binario | Permisos | Significado         |
| ----- | ------- | -------- | ------------------- |
| 0     | 000     | `---`    | Sin permisos        |
| 1     | 001     | `--x`    | Ejecutar            |
| 2     | 010     | `-w-`    | Escribir            |
| 3     | 011     | `-wx`    | Escribir + Ejecutar |
| 4     | 100     | `r--`    | Leer                |
| 5     | 101     | `r-x`    | Leer + Ejecutar     |
| 6     | 110     | `rw-`    | Leer + Escribir     |
| 7     | 111     | `rwx`    | Todos               |

## Permisos Especiales

| Permiso | Valor | Símbolo        | Ubicación   |
| ------- | ----- | -------------- | ----------- |
| SUID    | 4000  | `s` en usuario | `rws------` |
| SGID    | 2000  | `s` en grupo   | `---rws---` |
| Sticky  | 1000  | `t` en otros   | `------rwt` |

---

<p align="center">
  <a href="../4-recursos/03-herramientas.md">← Herramientas</a> |
  <a href="../README.md">Volver al Índice →</a>
</p>
