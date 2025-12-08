# 🔐 Permisos en Linux

<p align="center">
  <img src="../0-assets/02-linux-permisos.svg" alt="Permisos Linux" width="100%">
</p>

## Introducción

El sistema de permisos de Linux controla quién puede leer, escribir o ejecutar archivos. Entenderlos es **crítico** para escalada de privilegios.

> **WHY:** Permisos mal configurados son una de las principales vías de escalada.  
> **WHAT FOR:** Identificar archivos explotables, modificar configuraciones.  
> **IMPACT:** Pasar de usuario básico a root.

---

## 📊 Estructura de Permisos

```
┌─────────────────────────────────────────────────────────────────┐
│  PERMISOS EN LINUX                                              │
├─────────────────────────────────────────────────────────────────┤
│                                                                 │
│    -rwxr-xr--  1  kali  kali  4096  Dec 8 10:00  archivo.txt    │
│    │└┬┘└┬┘└┬┘     └─┬─┘ └─┬─┘                                   │
│    │ │  │  │        │     │                                     │
│    │ │  │  │        │     └── Grupo propietario                 │
│    │ │  │  │        └──────── Usuario propietario               │
│    │ │  │  └───────────────── Otros (everyone else)             │
│    │ │  └──────────────────── Grupo                             │
│    │ └─────────────────────── Usuario (owner)                   │
│    └───────────────────────── Tipo de archivo                   │
│                                                                 │
└─────────────────────────────────────────────────────────────────┘
```

---

## 🔤 Los Tres Permisos Básicos

| Permiso | Símbolo | Valor | En Archivo    | En Directorio         |
| ------- | ------- | ----- | ------------- | --------------------- |
| Read    | `r`     | 4     | Ver contenido | Listar contenido      |
| Write   | `w`     | 2     | Modificar     | Crear/borrar archivos |
| Execute | `x`     | 1     | Ejecutar      | Acceder (cd)          |

### Ejemplo Detallado

```bash
-rwxr-xr--

# Desglose:
# -     = Archivo regular
# rwx   = Usuario: read + write + execute (7)
# r-x   = Grupo: read + execute (5)
# r--   = Otros: read only (4)

# Valor numérico: 754
```

---

## 🔢 Notación Numérica (Octal)

Cada permiso tiene un valor:

```
┌───────────────────────────────────────┐
│  CÁLCULO DE PERMISOS                  │
├───────────────────────────────────────┤
│                                       │
│  r = 4    w = 2    x = 1              │
│                                       │
│  rwx = 4 + 2 + 1 = 7                  │
│  rw- = 4 + 2 + 0 = 6                  │
│  r-x = 4 + 0 + 1 = 5                  │
│  r-- = 4 + 0 + 0 = 4                  │
│  --- = 0 + 0 + 0 = 0                  │
│                                       │
└───────────────────────────────────────┘
```

### Combinaciones Comunes

| Permisos    | Octal | Uso Típico                 |
| ----------- | ----- | -------------------------- |
| `rwxrwxrwx` | 777   | ⚠️ Acceso total (inseguro) |
| `rwxr-xr-x` | 755   | Ejecutables, directorios   |
| `rw-r--r--` | 644   | Archivos de configuración  |
| `rw-------` | 600   | Archivos privados          |
| `rwx------` | 700   | Scripts privados           |
| `rwxrwxr-x` | 775   | Compartido con grupo       |

---

## ⚙️ Comandos de Permisos

### chmod - Cambiar Permisos

```bash
# WHY: Modificar permisos de archivos
# WHAT FOR: Hacer ejecutables, proteger archivos
# IMPACT: Control de acceso

# Notación numérica
chmod 755 script.sh       # rwxr-xr-x
chmod 644 config.txt      # rw-r--r--
chmod 600 id_rsa          # rw------- (llave SSH)

# Notación simbólica
chmod u+x script.sh       # Agregar execute al usuario
chmod g-w archivo.txt     # Quitar write al grupo
chmod o-rwx privado.txt   # Quitar todo a otros
chmod a+r publico.txt     # Agregar read a todos (all)

# Recursivo (directorios)
chmod -R 755 /var/www/html/
```

### Notación Simbólica

| Símbolo | Significado            |
| ------- | ---------------------- |
| `u`     | Usuario (owner)        |
| `g`     | Grupo                  |
| `o`     | Otros                  |
| `a`     | Todos (all)            |
| `+`     | Agregar permiso        |
| `-`     | Quitar permiso         |
| `=`     | Establecer exactamente |

```bash
# Ejemplos
chmod u=rwx,g=rx,o=r archivo    # Equivale a 754
chmod u+x,g+x script.sh         # Agregar execute
chmod go-w archivo.txt          # Quitar write a grupo y otros
```

### chown - Cambiar Propietario

```bash
# WHY: Cambiar dueño de archivos
# WHAT FOR: Asignar archivos a usuarios/servicios
# IMPACT: Control de propiedad

# Cambiar usuario propietario
sudo chown kali archivo.txt

# Cambiar usuario y grupo
sudo chown kali:kali archivo.txt

# Recursivo
sudo chown -R www-data:www-data /var/www/html/
```

### chgrp - Cambiar Grupo

```bash
# Cambiar solo el grupo
sudo chgrp developers proyecto/

# Recursivo
sudo chgrp -R developers proyecto/
```

---

## ⚡ Permisos Especiales

Existen tres permisos especiales que son **críticos** para pentesting:

### SUID (Set User ID) - Valor: 4

El archivo se ejecuta con los permisos del **propietario**, no del usuario que lo ejecuta.

```bash
# WHY: Permite ejecutar como root sin ser root
# WHAT FOR: Escalada de privilegios si está mal configurado
# IMPACT: Ejecución de código como root

# Identificar archivos SUID
find / -perm -4000 -type f 2>/dev/null

# Ejemplo: passwd tiene SUID
ls -la /usr/bin/passwd
# -rwsr-xr-x 1 root root 68208 /usr/bin/passwd
#    ^-- s en lugar de x = SUID

# Establecer SUID
chmod u+s programa
chmod 4755 programa
```

### SGID (Set Group ID) - Valor: 2

- En archivos: se ejecuta con permisos del grupo propietario
- En directorios: archivos nuevos heredan el grupo del directorio

```bash
# Identificar archivos SGID
find / -perm -2000 -type f 2>/dev/null

# Ejemplo
ls -la /usr/bin/wall
# -rwxr-sr-x 1 root tty 19024 /usr/bin/wall
#       ^-- s en lugar de x = SGID

# Establecer SGID
chmod g+s directorio
chmod 2755 directorio
```

### Sticky Bit - Valor: 1

En directorios: solo el propietario puede borrar sus archivos.

```bash
# Ejemplo clásico: /tmp
ls -la / | grep tmp
# drwxrwxrwt 10 root root 4096 /tmp
#         ^-- t en lugar de x = sticky bit

# Establecer sticky bit
chmod +t directorio
chmod 1777 directorio
```

### Resumen de Permisos Especiales

| Permiso | Valor | En Archivo         | En Directorio    |
| ------- | ----- | ------------------ | ---------------- |
| SUID    | 4000  | Ejecuta como owner | -                |
| SGID    | 2000  | Ejecuta como grupo | Hereda grupo     |
| Sticky  | 1000  | -                  | Solo owner borra |

---

## 🔍 Encontrar Permisos Peligrosos

### Archivos SUID/SGID (Escalada de Privilegios)

```bash
# WHY: SUID mal configurados permiten escalada
# WHAT FOR: Obtener shell como root
# IMPACT: Compromiso total del sistema

# Buscar SUID
find / -perm -4000 -type f 2>/dev/null

# Buscar SGID
find / -perm -2000 -type f 2>/dev/null

# Buscar ambos
find / -perm /6000 -type f 2>/dev/null

# SUID de root específicamente
find / -user root -perm -4000 -type f 2>/dev/null
```

### Archivos con Permisos de Escritura

```bash
# Archivos escribibles por todos
find / -perm -002 -type f 2>/dev/null

# Directorios escribibles
find / -perm -002 -type d 2>/dev/null

# Archivos escribibles por mi grupo
find / -group $(id -gn) -perm -020 -type f 2>/dev/null
```

### Configuraciones Sensibles Legibles

```bash
# Buscar archivos de configuración legibles
find /etc -readable -type f 2>/dev/null | head -20

# Buscar archivos con passwords
grep -r "password" /etc/ 2>/dev/null
grep -r "passwd" /var/www/ 2>/dev/null
```

---

## 👤 Usuarios y Grupos

### Ver Información de Usuario

```bash
# Usuario actual
whoami
id

# Información completa
id kali
# uid=1000(kali) gid=1000(kali) groups=1000(kali),27(sudo)

# Grupos del usuario actual
groups
```

### Archivos de Usuarios

```bash
# Lista de usuarios
cat /etc/passwd

# Formato:
# usuario:x:UID:GID:comentario:home:shell
# kali:x:1000:1000:Kali,,,:/home/kali:/bin/bash

# Usuarios con shell (pueden hacer login)
grep -v "nologin\|false" /etc/passwd

# Hashes de contraseñas (solo root)
sudo cat /etc/shadow
```

### Archivos de Grupos

```bash
# Lista de grupos
cat /etc/group

# Formato:
# grupo:x:GID:miembros
# sudo:x:27:kali

# Grupo sudo (quién puede ser root)
grep sudo /etc/group
```

---

## 🎯 Checklist de Escalada de Privilegios

```bash
# 1. ¿Quién soy?
id
whoami
groups

# 2. ¿Puedo sudo?
sudo -l

# 3. ¿SUID explotables?
find / -perm -4000 -type f 2>/dev/null

# 4. ¿Archivos escribibles?
find /etc -writable -type f 2>/dev/null

# 5. ¿Cron jobs?
cat /etc/crontab
ls -la /etc/cron.*

# 6. ¿Configuraciones sensibles?
cat /etc/passwd
cat /etc/shadow 2>/dev/null
cat /etc/sudoers 2>/dev/null
```

---

## 📝 Resumen

```
┌─────────────────────────────────────────────────────────────────┐
│  PERMISOS - RESUMEN RÁPIDO                                      │
├─────────────────────────────────────────────────────────────────┤
│                                                                 │
│  BÁSICOS:     r=4  w=2  x=1                                     │
│               755 = rwxr-xr-x (ejecutables)                     │
│               644 = rw-r--r-- (archivos)                        │
│               600 = rw------- (privados)                        │
│                                                                 │
│  ESPECIALES:  SUID (4000) - Ejecuta como owner                  │
│               SGID (2000) - Ejecuta como grupo                  │
│               Sticky (1000) - Solo owner borra                  │
│                                                                 │
│  PELIGROSOS:  find / -perm -4000 -type f 2>/dev/null            │
│               (buscar SUID para escalada)                       │
│                                                                 │
└─────────────────────────────────────────────────────────────────┘
```

---

<p align="center">
  <a href="01-sistema-archivos.md">← Sistema de Archivos</a> |
  <a href="03-comandos-esenciales.md">Siguiente: Comandos Esenciales →</a>
</p>
