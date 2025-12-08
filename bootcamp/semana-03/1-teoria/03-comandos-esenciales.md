# 💻 Comandos Esenciales de Linux

<p align="center">
  <img src="../0-assets/03-comandos-linux.svg" alt="Comandos Linux" width="100%">
</p>

## Introducción

Dominar la línea de comandos es **fundamental** para cualquier pentester. Este documento cubre los comandos más usados.

> **WHY:** El terminal es tu herramienta principal en pentesting.  
> **WHAT FOR:** Navegar, buscar, manipular archivos y datos.  
> **IMPACT:** Eficiencia y velocidad en todas las fases del ataque.

---

## 📁 Navegación y Archivos

### Navegación Básica

```bash
# Mostrar directorio actual
pwd

# Cambiar directorio
cd /ruta/destino
cd ~                    # Ir a home
cd -                    # Ir al anterior
cd ..                   # Subir un nivel

# Listar archivos
ls                      # Básico
ls -la                  # Detallado + ocultos
ls -lah                 # + tamaños legibles
ls -latr                # Ordenado por tiempo
ls -laS                 # Ordenado por tamaño
```

### Manipulación de Archivos

```bash
# Copiar
cp origen destino
cp -r carpeta/ destino/     # Recursivo

# Mover/Renombrar
mv origen destino

# Crear directorio
mkdir nuevo_directorio
mkdir -p ruta/completa/dir   # Crear ruta completa

# Eliminar
rm archivo
rm -r carpeta/              # Recursivo
rm -rf carpeta/             # Forzado (¡cuidado!)

# Crear archivo vacío
touch archivo.txt

# Ver contenido
cat archivo.txt             # Todo el archivo
head -n 20 archivo.txt      # Primeras 20 líneas
tail -n 20 archivo.txt      # Últimas 20 líneas
tail -f /var/log/auth.log   # Seguir en tiempo real
less archivo.txt            # Navegable
more archivo.txt            # Paginado
```

---

## 🔍 Búsqueda

### find - Buscar Archivos

```bash
# WHY: Localizar archivos en el sistema
# WHAT FOR: Encontrar configuraciones, binarios, SUID
# IMPACT: Reconocimiento y escalada de privilegios

# Por nombre
find /home -name "*.txt"
find / -name "passwd" 2>/dev/null

# Por tipo
find /var -type f           # Solo archivos
find /etc -type d           # Solo directorios
find / -type l              # Solo enlaces

# Por permisos
find / -perm -4000 2>/dev/null     # SUID
find / -perm -2000 2>/dev/null     # SGID
find / -perm -002 2>/dev/null      # Escribible por todos

# Por usuario/grupo
find / -user root -perm -4000 2>/dev/null
find /home -user kali

# Por tiempo
find /var/log -mtime -1     # Modificados últimas 24h
find /tmp -mmin -30         # Modificados últimos 30 min

# Por tamaño
find / -size +100M 2>/dev/null      # Mayores a 100MB
find /home -size +1G 2>/dev/null    # Mayores a 1GB

# Ejecutar comando
find /tmp -name "*.sh" -exec chmod +x {} \;
find . -name "*.log" -delete
```

### grep - Buscar en Contenido

```bash
# WHY: Buscar patrones en archivos
# WHAT FOR: Encontrar passwords, configuraciones, datos
# IMPACT: Extracción de información sensible

# Búsqueda básica
grep "password" archivo.txt
grep "error" /var/log/syslog

# Opciones útiles
grep -i "password"          # Ignorar mayúsculas
grep -r "password" /etc/    # Recursivo
grep -n "error"             # Mostrar número de línea
grep -v "debug"             # Invertir (excluir)
grep -c "error"             # Contar coincidencias
grep -l "password" *        # Solo nombres de archivo

# Expresiones regulares
grep -E "user|pass" archivo
grep -E "[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}" # IPs

# Contexto
grep -A 3 "error"           # 3 líneas después
grep -B 3 "error"           # 3 líneas antes
grep -C 3 "error"           # 3 líneas antes y después
```

### which, whereis, locate

```bash
# Encontrar binarios
which python
which nmap

# Buscar binario, fuente y manual
whereis nmap

# Búsqueda rápida en base de datos
locate passwd
sudo updatedb              # Actualizar base de datos
```

---

## 📝 Procesamiento de Texto

### cut - Extraer Columnas

```bash
# WHY: Extraer campos específicos de datos
# WHAT FOR: Parsear /etc/passwd, logs, etc.
# IMPACT: Extracción de usuarios, IPs, etc.

# Por delimitador
cut -d ':' -f 1 /etc/passwd          # Usuario
cut -d ':' -f 1,3 /etc/passwd        # Usuario y UID
cut -d ':' -f 1,6,7 /etc/passwd      # Usuario, home, shell

# Por caracteres
cut -c 1-10 archivo.txt              # Caracteres 1-10
```

### awk - Procesamiento Avanzado

```bash
# WHY: Procesamiento potente de texto
# WHAT FOR: Extraer y transformar datos
# IMPACT: Parsing de logs, salidas de comandos

# Imprimir columnas
awk '{print $1}' archivo             # Primera columna
awk '{print $1, $3}' archivo         # Columnas 1 y 3
awk '{print $NF}' archivo            # Última columna

# Con delimitador
awk -F ':' '{print $1}' /etc/passwd

# Condiciones
awk -F ':' '$3 >= 1000 {print $1}' /etc/passwd   # UID >= 1000
awk '/error/ {print}' log.txt                     # Líneas con error

# Ejemplos prácticos
# Usuarios con shell bash
awk -F ':' '$7 == "/bin/bash" {print $1}' /etc/passwd

# Sumar columna
awk '{sum += $1} END {print sum}' numeros.txt
```

### sed - Editar Streams

```bash
# WHY: Editar texto en flujo
# WHAT FOR: Reemplazar, eliminar líneas
# IMPACT: Modificar archivos y salidas

# Reemplazar
sed 's/viejo/nuevo/' archivo          # Primera ocurrencia
sed 's/viejo/nuevo/g' archivo         # Todas las ocurrencias
sed -i 's/viejo/nuevo/g' archivo      # Modificar archivo

# Eliminar líneas
sed '/patron/d' archivo               # Líneas con patrón
sed '1,5d' archivo                    # Líneas 1-5

# Mostrar líneas específicas
sed -n '10,20p' archivo               # Líneas 10-20
sed -n '5p' archivo                   # Línea 5
```

### sort y uniq

```bash
# Ordenar
sort archivo.txt
sort -n numeros.txt          # Numérico
sort -r archivo.txt          # Reverso
sort -u archivo.txt          # Único (elimina duplicados)

# Eliminar duplicados (requiere estar ordenado)
sort archivo.txt | uniq
sort archivo.txt | uniq -c    # Contar ocurrencias
sort archivo.txt | uniq -d    # Solo duplicados
```

### wc - Contar

```bash
# Contar líneas, palabras, bytes
wc archivo.txt
wc -l archivo.txt             # Solo líneas
wc -w archivo.txt             # Solo palabras
wc -c archivo.txt             # Solo bytes
```

---

## 🔀 Redirección y Pipes

### Redirección de Salida

```bash
# WHY: Guardar resultados y combinar comandos
# WHAT FOR: Logging, procesamiento de datos
# IMPACT: Automatización y análisis

# Escribir a archivo (sobrescribe)
echo "texto" > archivo.txt
ls -la > listado.txt

# Agregar a archivo
echo "más texto" >> archivo.txt

# Redirigir errores
comando 2> errores.txt

# Redirigir todo
comando > salida.txt 2>&1
comando &> todo.txt

# Descartar errores
find / -name "passwd" 2>/dev/null
```

### Pipes (|)

```bash
# Conectar salida de un comando a entrada de otro
cat /etc/passwd | grep bash
ls -la | grep ".txt"
cat access.log | cut -d ' ' -f 1 | sort | uniq -c | sort -rn

# Ejemplos prácticos
# Top 10 IPs en log
cat access.log | awk '{print $1}' | sort | uniq -c | sort -rn | head -10

# Usuarios con UID >= 1000
cat /etc/passwd | awk -F ':' '$3 >= 1000 {print $1}'

# Buscar y contar
grep -r "error" /var/log/ 2>/dev/null | wc -l
```

### tee - Bifurcar Salida

```bash
# Ver en pantalla Y guardar a archivo
comando | tee archivo.txt
comando | tee -a archivo.txt     # Append
```

---

## 📦 Gestión de Paquetes

### APT (Debian/Ubuntu/Kali)

```bash
# WHY: Instalar y actualizar software
# WHAT FOR: Obtener herramientas de pentesting
# IMPACT: Mantener sistema y herramientas actualizados

# Actualizar lista de paquetes
sudo apt update

# Actualizar sistema
sudo apt upgrade
sudo apt full-upgrade

# Instalar paquete
sudo apt install nmap
sudo apt install -y paquete       # Sin confirmación

# Buscar paquetes
apt search keyword
apt show paquete

# Eliminar paquete
sudo apt remove paquete
sudo apt purge paquete            # + configuración
sudo apt autoremove               # Dependencias huérfanas

# Limpiar caché
sudo apt clean
sudo apt autoclean
```

---

## 🔧 Información del Sistema

```bash
# Sistema operativo
uname -a                          # Todo
cat /etc/os-release               # Distribución
hostnamectl                       # Info del host

# Hardware
lscpu                             # CPU
free -h                           # Memoria
df -h                             # Disco
lsblk                             # Dispositivos de bloque
lspci                             # Dispositivos PCI
lsusb                             # Dispositivos USB

# Red
ip addr                           # Interfaces
ip route                          # Rutas
ss -tlnp                          # Puertos escuchando

# Procesos
ps aux                            # Todos los procesos
top                               # Monitor interactivo
htop                              # Monitor mejorado

# Usuarios
who                               # Usuarios conectados
w                                 # + qué están haciendo
last                              # Últimos logins
```

---

## 🔐 Compresión y Archivos

```bash
# tar
tar -cvf archivo.tar directorio/       # Crear
tar -xvf archivo.tar                   # Extraer
tar -tvf archivo.tar                   # Listar

# tar.gz
tar -czvf archivo.tar.gz directorio/   # Crear comprimido
tar -xzvf archivo.tar.gz               # Extraer

# tar.bz2
tar -cjvf archivo.tar.bz2 directorio/
tar -xjvf archivo.tar.bz2

# zip
zip -r archivo.zip directorio/
unzip archivo.zip

# gzip
gzip archivo                           # Comprime (reemplaza)
gunzip archivo.gz                      # Descomprime
```

---

## 📊 Resumen de Comandos

```
┌────────────────────────────────────────────────────────────────┐
│  COMANDOS MÁS USADOS                                           │
├────────────────────────────────────────────────────────────────┤
│                                                                │
│  NAVEGACIÓN:   pwd, cd, ls -la                                 │
│  ARCHIVOS:     cat, head, tail, less, cp, mv, rm               │
│  BÚSQUEDA:     find, grep, locate                              │
│  TEXTO:        cut, awk, sed, sort, uniq                       │
│  PIPES:        | (pipe), > >> (redirect), 2>/dev/null          │
│  PAQUETES:     apt update, apt install                         │
│  SISTEMA:      uname -a, ps aux, top, df -h, free -h           │
│                                                                │
└────────────────────────────────────────────────────────────────┘
```

---

<p align="center">
  <a href="02-permisos-linux.md">← Permisos</a> |
  <a href="04-administracion-sistema.md">Siguiente: Administración →</a>
</p>
