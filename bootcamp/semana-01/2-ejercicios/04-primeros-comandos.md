# 🖥️ Ejercicio 04: Primeros Comandos en Kali

## Objetivo

Familiarizarte con los comandos básicos de Linux que usarás constantemente durante el bootcamp.

> **WHY:** El terminal es la herramienta principal de un pentester.  
> **WHAT FOR:** Dominar la línea de comandos para ser eficiente.  
> **IMPACT:** Base esencial para todas las técnicas de hacking.

---

## 🚀 Abrir Terminal

```
Método 1: Clic derecho en escritorio > "Open Terminal Here"
Método 2: Ctrl + Alt + T
Método 3: Menú > Applications > System > Terminal
```

---

## 📂 Navegación del Sistema de Archivos

### Comandos Esenciales

```bash
# WHY: Necesitas moverte por el sistema de archivos constantemente
# WHAT FOR: Acceder a herramientas, scripts y archivos de configuración
# IMPACT: Eficiencia en la navegación = más tiempo para hacking

# Ver directorio actual
pwd
# Salida: /home/kali

# Listar contenido del directorio
ls
ls -la          # Lista detallada con archivos ocultos
ls -lah         # Con tamaños legibles (human-readable)

# Cambiar de directorio
cd /home        # Ir a /home
cd ..           # Subir un nivel
cd ~            # Ir al home del usuario
cd -            # Volver al directorio anterior

# Crear directorios
mkdir laboratorio
mkdir -p lab/semana-01/ejercicios    # Crear estructura completa

# Crear archivos
touch archivo.txt
echo "Hola mundo" > archivo.txt      # Crear con contenido

# Copiar archivos
cp archivo.txt copia.txt
cp -r carpeta/ carpeta_backup/       # Copiar directorios

# Mover/Renombrar
mv archivo.txt nuevo_nombre.txt
mv archivo.txt /ruta/destino/

# Eliminar (¡cuidado!)
rm archivo.txt
rm -r carpeta/           # Eliminar directorio
rm -rf carpeta/          # Forzar eliminación (peligroso)
```

### Ejercicio Práctico: Crear Estructura del Bootcamp

```bash
# Crear estructura de trabajo
cd ~
mkdir -p bootcamp-lab/{semana-01,semana-02,herramientas,notas}
cd bootcamp-lab
ls -la

# Ver estructura
tree    # Si está instalado
# Si no: sudo apt install tree
```

---

## 📄 Manipulación de Archivos

```bash
# WHY: Leer y modificar archivos es fundamental para análisis
# WHAT FOR: Revisar logs, configuraciones, scripts, resultados
# IMPACT: Capacidad de análisis y documentación

# Ver contenido completo
cat archivo.txt

# Ver contenido paginado
less archivo.txt       # Navegar con flechas, q para salir
more archivo.txt       # Similar a less

# Ver primeras/últimas líneas
head archivo.txt       # Primeras 10 líneas
head -n 20 archivo.txt # Primeras 20 líneas
tail archivo.txt       # Últimas 10 líneas
tail -f archivo.txt    # Seguir archivo en tiempo real (logs)

# Buscar texto dentro de archivos
grep "texto" archivo.txt
grep -r "texto" /carpeta/    # Búsqueda recursiva
grep -i "texto" archivo.txt  # Ignorar mayúsculas/minúsculas
grep -n "texto" archivo.txt  # Mostrar número de línea

# Contar líneas, palabras, caracteres
wc archivo.txt
wc -l archivo.txt      # Solo líneas
```

---

## 🔐 Permisos y Usuarios

```bash
# WHY: Los permisos determinan qué puedes hacer con cada archivo
# WHAT FOR: Ejecutar scripts, acceder a archivos de configuración
# IMPACT: Entender escalada de privilegios y seguridad

# Ver permisos
ls -la
# Ejemplo: -rwxr-xr-x 1 kali kali 1234 Dec 1 10:00 script.sh
# -rwxr-xr-x = tipo + permisos (owner/group/others)
# r=read(4), w=write(2), x=execute(1)

# Cambiar permisos
chmod +x script.sh           # Agregar ejecución
chmod 755 script.sh          # rwxr-xr-x
chmod 644 archivo.txt        # rw-r--r--

# Cambiar propietario
sudo chown kali:kali archivo.txt
sudo chown -R kali:kali carpeta/

# Ver usuario actual
whoami
id
```

### Tabla de Permisos

| Permiso | Octal | Significado                     |
| ------- | ----- | ------------------------------- |
| rwx     | 7     | Lectura + Escritura + Ejecución |
| rw-     | 6     | Lectura + Escritura             |
| r-x     | 5     | Lectura + Ejecución             |
| r--     | 4     | Solo Lectura                    |
| -wx     | 3     | Escritura + Ejecución           |
| -w-     | 2     | Solo Escritura                  |
| --x     | 1     | Solo Ejecución                  |
| ---     | 0     | Sin permisos                    |

---

## 🌐 Comandos de Red

```bash
# WHY: El reconocimiento de red es la base del pentesting
# WHAT FOR: Identificar tu IP, verificar conectividad, analizar tráfico
# IMPACT: Capacidad de mapear y entender redes

# Ver interfaces y direcciones IP
ip addr
ip a                    # Abreviado
ifconfig               # Comando clásico (deprecated pero útil)

# Ver tabla de rutas
ip route
route -n

# Test de conectividad
ping -c 4 google.com    # 4 pings
ping -c 4 192.168.56.1

# Resolución DNS
nslookup google.com
dig google.com
host google.com

# Ver conexiones activas
netstat -tuln           # Puertos escuchando
ss -tuln                # Versión moderna de netstat

# Ver procesos de red
sudo netstat -tulnp     # Con PIDs
sudo ss -tulnp

# Descargar archivos
wget https://ejemplo.com/archivo.zip
curl https://ejemplo.com/archivo.zip -o archivo.zip
curl ifconfig.me        # Ver tu IP pública
```

---

## 🔍 Búsqueda y Localización

```bash
# WHY: Encontrar archivos y herramientas rápidamente
# WHAT FOR: Localizar binarios, configuraciones, logs
# IMPACT: Eficiencia en el trabajo diario

# Buscar archivos
find / -name "archivo.txt" 2>/dev/null
find /home -name "*.txt"
find / -type f -name "*.conf" 2>/dev/null
find / -perm -4000 2>/dev/null    # Archivos SUID (importante para privesc)

# Localizar binarios
which nmap
whereis python
locate nmap             # Más rápido pero necesita updatedb

# Buscar en el historial de comandos
history
history | grep "nmap"
Ctrl + R                # Búsqueda reversa interactiva
```

---

## 📦 Gestión de Paquetes

```bash
# WHY: Instalar y actualizar herramientas de hacking
# WHAT FOR: Tener las últimas versiones de las herramientas
# IMPACT: Acceso a nuevas funcionalidades y correcciones

# Actualizar lista de paquetes
sudo apt update

# Actualizar paquetes instalados
sudo apt upgrade -y
sudo apt full-upgrade -y    # Actualización completa

# Instalar paquetes
sudo apt install nombre-paquete
sudo apt install nmap wireshark gobuster -y

# Buscar paquetes
apt search "keyword"
apt-cache search nmap

# Remover paquetes
sudo apt remove nombre-paquete
sudo apt autoremove         # Limpiar dependencias huérfanas

# Ver paquetes instalados
dpkg -l | grep nmap
apt list --installed
```

---

## 💻 Información del Sistema

```bash
# WHY: Conocer el sistema donde estás trabajando
# WHAT FOR: Identificar versiones, recursos, servicios
# IMPACT: Contexto para la enumeración y post-explotación

# Información del sistema
uname -a                # Info completa del kernel
cat /etc/os-release     # Info de la distribución
hostnamectl             # Info del host

# Recursos del sistema
free -h                 # Memoria
df -h                   # Espacio en disco
top                     # Procesos en tiempo real
htop                    # Top mejorado (más visual)

# Procesos
ps aux                  # Todos los procesos
ps aux | grep python    # Filtrar procesos

# Servicios
systemctl status ssh
systemctl start ssh
systemctl stop ssh
systemctl enable ssh    # Iniciar al boot
```

---

## ⌨️ Atajos de Terminal Útiles

| Atajo      | Función                                 |
| ---------- | --------------------------------------- |
| `Ctrl + C` | Cancelar comando actual                 |
| `Ctrl + Z` | Suspender proceso (bg/fg para reanudar) |
| `Ctrl + D` | Cerrar terminal / EOF                   |
| `Ctrl + L` | Limpiar pantalla                        |
| `Ctrl + A` | Ir al inicio de la línea                |
| `Ctrl + E` | Ir al final de la línea                 |
| `Ctrl + U` | Borrar desde cursor al inicio           |
| `Ctrl + K` | Borrar desde cursor al final            |
| `Ctrl + R` | Buscar en historial                     |
| `Tab`      | Autocompletar                           |
| `Tab Tab`  | Mostrar todas las opciones              |
| `!!`       | Repetir último comando                  |
| `!$`       | Último argumento del comando anterior   |

---

## 📝 Redirección y Pipes

```bash
# WHY: Combinar comandos y guardar resultados
# WHAT FOR: Automatizar tareas y filtrar información
# IMPACT: Flujos de trabajo eficientes

# Redirección de salida
echo "texto" > archivo.txt     # Sobrescribe
echo "texto" >> archivo.txt    # Añade al final

# Redirección de errores
comando 2> errores.txt         # Solo errores
comando > salida.txt 2>&1      # Salida y errores

# Pipes (conectar comandos)
cat archivo.txt | grep "texto"
ps aux | grep python
ls -la | head -10
nmap -sn 192.168.56.0/24 | grep "Nmap scan"
```

---

## 🎯 Ejercicio Final: Script de Información

Crea tu primer script de reconocimiento:

```bash
#!/bin/bash
#====================================
# Bootcamp Hacking Ético - Semana 01
# Ejercicio: Mi primer script de info
# Descripción: Recopila información básica del sistema
#
# WHY: Automatizar la recolección de info del sistema
# WHAT FOR: Practicar scripting y comandos
# IMPACT: Base para futuros scripts de reconocimiento
#
# ⚠️ ADVERTENCIA: Solo para uso educativo
# en entornos autorizados y controlados.
#====================================

echo "================================"
echo "    INFORMACIÓN DEL SISTEMA"
echo "================================"
echo ""
echo "[+] Usuario actual:"
whoami
echo ""
echo "[+] Hostname:"
hostname
echo ""
echo "[+] Sistema operativo:"
cat /etc/os-release | grep PRETTY_NAME
echo ""
echo "[+] Kernel:"
uname -r
echo ""
echo "[+] Interfaces de red:"
ip -4 addr | grep inet
echo ""
echo "[+] Conexiones activas:"
ss -tuln | head -10
echo ""
echo "================================"
echo "    FIN DEL REPORTE"
echo "================================"
```

### Ejecutar el Script

```bash
# Guardar como info-sistema.sh
nano info-sistema.sh
# Pegar el contenido, Ctrl+X, Y, Enter

# Dar permisos de ejecución
chmod +x info-sistema.sh

# Ejecutar
./info-sistema.sh
```

---

## 🎯 Checklist de Completado

- [ ] Navegar por el sistema de archivos (cd, ls, pwd)
- [ ] Crear y manipular archivos (touch, cat, nano)
- [ ] Entender permisos (chmod, chown)
- [ ] Comandos de red básicos (ip addr, ping)
- [ ] Buscar archivos (find, grep)
- [ ] Gestionar paquetes (apt)
- [ ] Usar pipes y redirección
- [ ] Crear y ejecutar un script básico

---

## ⏭️ Siguiente Paso

¡Felicidades! Has completado los ejercicios de la Semana 01.  
Continúa con el proyecto de la semana:
**[../3-proyecto/proyecto-laboratorio.md](../3-proyecto/proyecto-laboratorio.md)**

---

<p align="center">
  <a href="03-configurar-red.md">← Anterior</a> |
  <a href="../3-proyecto/proyecto-laboratorio.md">Siguiente: Proyecto →</a>
</p>
