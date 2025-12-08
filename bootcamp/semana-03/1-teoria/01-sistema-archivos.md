# 📁 Sistema de Archivos Linux (FHS)

<p align="center">
  <img src="../0-assets/01-linux-filesystem.svg" alt="Sistema de Archivos Linux" width="100%">
</p>

## Introducción

El **Filesystem Hierarchy Standard (FHS)** define la estructura de directorios en sistemas Linux. Conocerla es esencial para el pentesting.

> **WHY:** Saber dónde están los archivos críticos es fundamental para la explotación.  
> **WHAT FOR:** Localizar configuraciones, credenciales, logs y binarios.  
> **IMPACT:** Eficiencia en reconocimiento post-explotación.

---

## 🌳 Estructura de Directorios

```
/                          ← Raíz del sistema (root)
├── bin/                   ← Binarios esenciales (ls, cp, cat)
├── boot/                  ← Archivos de arranque (kernel, grub)
├── dev/                   ← Dispositivos del sistema
├── etc/                   ← Configuraciones del sistema ⚠️
├── home/                  ← Directorios de usuarios
│   ├── kali/
│   └── usuario/
├── lib/                   ← Bibliotecas compartidas
├── media/                 ← Puntos de montaje removibles
├── mnt/                   ← Puntos de montaje temporales
├── opt/                   ← Software opcional/terceros
├── proc/                  ← Sistema de archivos virtual (procesos)
├── root/                  ← Home del usuario root ⚠️
├── run/                   ← Datos de runtime
├── sbin/                  ← Binarios del sistema (root)
├── srv/                   ← Datos de servicios
├── sys/                   ← Sistema de archivos virtual (kernel)
├── tmp/                   ← Archivos temporales ⚠️
├── usr/                   ← Programas de usuario
│   ├── bin/
│   ├── lib/
│   ├── local/
│   └── share/
└── var/                   ← Datos variables
    ├── log/               ← Logs del sistema ⚠️
    ├── www/               ← Archivos web
    └── tmp/
```

---

## 📍 Directorios Críticos para Pentesting

### /etc - Configuraciones

| Archivo                | Contenido             | Importancia |
| ---------------------- | --------------------- | ----------- |
| `/etc/passwd`          | Usuarios del sistema  | ⭐⭐⭐⭐⭐  |
| `/etc/shadow`          | Hashes de contraseñas | ⭐⭐⭐⭐⭐  |
| `/etc/group`           | Grupos del sistema    | ⭐⭐⭐⭐    |
| `/etc/sudoers`         | Configuración sudo    | ⭐⭐⭐⭐⭐  |
| `/etc/hosts`           | Resolución local DNS  | ⭐⭐⭐      |
| `/etc/crontab`         | Tareas programadas    | ⭐⭐⭐⭐    |
| `/etc/ssh/sshd_config` | Configuración SSH     | ⭐⭐⭐⭐    |

```bash
# WHY: Estos archivos contienen información sensible
# WHAT FOR: Escalar privilegios, pivotar, persistencia
# IMPACT: Comprometer el sistema completo

# Ver usuarios del sistema
cat /etc/passwd

# Ver grupos
cat /etc/group

# Intentar leer hashes (requiere root)
cat /etc/shadow
```

### /var/log - Logs del Sistema

| Archivo             | Contenido             |
| ------------------- | --------------------- |
| `/var/log/auth.log` | Autenticaciones       |
| `/var/log/syslog`   | Mensajes del sistema  |
| `/var/log/apache2/` | Logs del servidor web |
| `/var/log/mysql/`   | Logs de MySQL         |
| `/var/log/wtmp`     | Historial de logins   |

```bash
# WHY: Los logs revelan actividad y posibles vectores
# WHAT FOR: Reconocimiento, borrar huellas
# IMPACT: Información sobre servicios y usuarios

# Últimos logins
last

# Intentos de login fallidos
lastb

# Ver logs en tiempo real
tail -f /var/log/auth.log
```

### /tmp y /var/tmp - Temporales

```bash
# WHY: Directorios con permisos de escritura para todos
# WHAT FOR: Subir exploits, scripts, shells
# IMPACT: Ejecución de código sin privilegios especiales

# Características:
# - Permisos 1777 (sticky bit)
# - Cualquier usuario puede escribir
# - Solo el propietario puede borrar sus archivos

ls -la /tmp
# drwxrwxrwt 10 root root 4096 Dec  8 10:00 tmp
#         ^-- sticky bit
```

### /home - Directorios de Usuario

```bash
# WHY: Contiene archivos personales y configuraciones
# WHAT FOR: Buscar credenciales, llaves SSH, historial
# IMPACT: Acceso a recursos del usuario

# Archivos interesantes en home:
~/.bash_history       # Historial de comandos ⚠️
~/.ssh/               # Llaves SSH
~/.ssh/id_rsa         # Llave privada ⚠️
~/.ssh/authorized_keys
~/.bashrc             # Configuración de shell
~/.profile
~/.gitconfig          # Configuración git
~/.mysql_history      # Historial MySQL
```

### /proc - Sistema Virtual

```bash
# WHY: Información del kernel y procesos en tiempo real
# WHAT FOR: Enumerar procesos, obtener info del sistema
# IMPACT: Reconocimiento sin dejar logs

# Información del sistema
cat /proc/version          # Versión del kernel
cat /proc/cpuinfo          # Info de CPU
cat /proc/meminfo          # Info de memoria

# Procesos (cada PID tiene directorio)
ls /proc/1/                # Proceso init/systemd
cat /proc/1/cmdline        # Línea de comandos

# Variables de entorno de un proceso
cat /proc/[PID]/environ

# Archivos abiertos
ls -la /proc/[PID]/fd/
```

---

## 🔗 Rutas Absolutas vs Relativas

### Ruta Absoluta

Empieza desde la raíz (`/`), es la ruta completa.

```bash
# Siempre funciona sin importar dónde estés
cat /etc/passwd
cd /home/kali/Documents
```

### Ruta Relativa

Relativa al directorio actual.

```bash
# Depende de tu ubicación actual
cd Documents           # Entrar a Documents desde donde estés
cat ../archivo.txt     # Archivo en directorio padre
cat ./script.sh        # Archivo en directorio actual
```

### Atajos de Navegación

| Símbolo | Significado             | Ejemplo       |
| ------- | ----------------------- | ------------- |
| `/`     | Raíz del sistema        | `cd /`        |
| `~`     | Home del usuario actual | `cd ~`        |
| `.`     | Directorio actual       | `./script.sh` |
| `..`    | Directorio padre        | `cd ..`       |
| `-`     | Directorio anterior     | `cd -`        |

---

## 📄 Tipos de Archivos

Linux distingue varios tipos de archivos:

```bash
# Ver tipo con ls -l (primer carácter)
ls -la /dev /etc /home

# Tipos:
# -  Archivo regular
# d  Directorio
# l  Enlace simbólico
# c  Dispositivo de caracteres
# b  Dispositivo de bloques
# s  Socket
# p  Pipe (FIFO)
```

| Tipo              | Símbolo | Ejemplo                     |
| ----------------- | ------- | --------------------------- |
| Regular           | `-`     | `-rw-r--r-- archivo.txt`    |
| Directorio        | `d`     | `drwxr-xr-x Documents`      |
| Enlace simbólico  | `l`     | `lrwxrwxrwx link -> target` |
| Dispositivo char  | `c`     | `crw-rw---- /dev/tty`       |
| Dispositivo block | `b`     | `brw-rw---- /dev/sda`       |
| Socket            | `s`     | `srwxrwxrwx mysql.sock`     |
| Pipe              | `p`     | `prw-r--r-- fifo`           |

---

## 🔗 Enlaces: Duros y Simbólicos

### Enlace Duro (Hard Link)

- Mismo inodo que el original
- No puede cruzar sistemas de archivos
- No puede apuntar a directorios
- Si borras el original, el enlace sigue funcionando

```bash
# Crear enlace duro
ln archivo.txt enlace_duro.txt

# Verificar (mismo inodo)
ls -li archivo.txt enlace_duro.txt
```

### Enlace Simbólico (Symbolic Link)

- Apunta a una ruta (como acceso directo)
- Puede cruzar sistemas de archivos
- Puede apuntar a directorios
- Si borras el original, el enlace se rompe

```bash
# Crear enlace simbólico
ln -s /ruta/original enlace_simbolico

# Ver a dónde apunta
ls -la enlace_simbolico
# lrwxrwxrwx 1 user user 14 Dec 8 enlace_simbolico -> /ruta/original

# Enlace a directorio
ln -s /var/log logs
```

---

## 🔍 Comandos de Navegación

```bash
# Mostrar directorio actual
pwd

# Cambiar directorio
cd /ruta/destino
cd ~              # Ir a home
cd -              # Ir a directorio anterior
cd ..             # Subir un nivel

# Listar contenidos
ls                # Básico
ls -la            # Detallado + ocultos
ls -lah           # + tamaños legibles
ls -latr          # Ordenado por tiempo (inverso)

# Árbol de directorios
tree              # Instalar: apt install tree
tree -L 2         # Limitar profundidad
tree -d           # Solo directorios
```

---

## 📝 Resumen de Rutas Críticas

```bash
# CONFIGURACIONES
/etc/passwd           # Usuarios
/etc/shadow           # Contraseñas (hash)
/etc/sudoers          # Permisos sudo
/etc/crontab          # Tareas programadas

# LOGS
/var/log/auth.log     # Autenticación
/var/log/syslog       # Sistema
/var/log/apache2/     # Web server

# TEMPORALES (escritura para todos)
/tmp/
/var/tmp/
/dev/shm/

# HOME DE USUARIO
~/.bash_history       # Historial
~/.ssh/               # Llaves SSH

# SISTEMA
/proc/                # Info del kernel
/sys/                 # Dispositivos
```

---

<p align="center">
  <a href="../README.md">← Índice</a> |
  <a href="02-permisos-linux.md">Siguiente: Permisos →</a>
</p>
