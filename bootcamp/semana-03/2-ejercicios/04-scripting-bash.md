# 📜 Ejercicio 04: Scripting Básico en Bash

## Objetivo

Aprender a crear scripts de Bash para automatizar tareas de pentesting.

> **WHY:** La automatización multiplica tu efectividad.  
> **WHAT FOR:** Crear herramientas personalizadas de reconocimiento.  
> **IMPACT:** Ahorro de tiempo y consistencia en ataques.

---

## 🎯 Preparación

```bash
# Crear directorio de trabajo
mkdir -p ~/bootcamp-hacking/semana-03/scripts-lab
cd ~/bootcamp-hacking/semana-03/scripts-lab
```

---

## 📝 Parte 1: Tu Primer Script

### Ejercicio 1.1: Hola Mundo

```bash
# Crear el script
cat > hola.sh << 'EOF'
#!/bin/bash
#====================================
# Bootcamp Hacking Ético - Semana 03
# Mi primer script
#====================================

echo "¡Hola, mundo del hacking ético!"
echo "Usuario actual: $(whoami)"
echo "Fecha: $(date)"
echo "Directorio: $(pwd)"
EOF

# Dar permisos de ejecución
chmod +x hola.sh

# Ejecutar
./hola.sh
```

### Ejercicio 1.2: Variables

```bash
cat > variables.sh << 'EOF'
#!/bin/bash

# Variables (sin espacios alrededor del =)
NOMBRE="Hacker Ético"
EDAD=25
SISTEMA=$(uname -s)
FECHA=$(date +%Y-%m-%d)

# Usar variables (con $)
echo "Nombre: $NOMBRE"
echo "Edad: $EDAD"
echo "Sistema: $SISTEMA"
echo "Fecha: $FECHA"

# Variables especiales
echo ""
echo "Nombre del script: $0"
echo "Número de argumentos: $#"
echo "Todos los argumentos: $@"
echo "Primer argumento: $1"
echo "PID del script: $$"
EOF

chmod +x variables.sh
./variables.sh argumento1 argumento2
```

---

## 🔄 Parte 2: Entrada del Usuario

### Ejercicio 2.1: Argumentos

```bash
cat > argumentos.sh << 'EOF'
#!/bin/bash
#====================================
# WHY: Recibir datos del usuario
# WHAT FOR: Scripts flexibles y reutilizables
# IMPACT: Herramientas más útiles
#====================================

# Verificar que se pasó un argumento
if [ -z "$1" ]; then
    echo "Uso: $0 <nombre>"
    echo "Ejemplo: $0 Juan"
    exit 1
fi

NOMBRE=$1
echo "¡Hola, $NOMBRE!"
echo "Bienvenido al Bootcamp de Hacking Ético"
EOF

chmod +x argumentos.sh
./argumentos.sh
./argumentos.sh "Estudiante"
```

### Ejercicio 2.2: Lectura Interactiva

```bash
cat > interactivo.sh << 'EOF'
#!/bin/bash

echo "=== Configuración de Escaneo ==="
echo ""

# Leer entrada del usuario
read -p "Ingresa la IP objetivo: " IP_OBJETIVO
read -p "Ingresa el rango de puertos (ej: 1-1000): " PUERTOS
read -sp "Ingresa la contraseña (oculta): " PASSWORD
echo ""

# Mostrar lo ingresado
echo ""
echo "Configuración:"
echo "  - IP: $IP_OBJETIVO"
echo "  - Puertos: $PUERTOS"
echo "  - Password: ********"
EOF

chmod +x interactivo.sh
./interactivo.sh
```

---

## 🔀 Parte 3: Condicionales

### Ejercicio 3.1: if-else Básico

```bash
cat > condicionales.sh << 'EOF'
#!/bin/bash

# Verificar si somos root
if [ "$(id -u)" -eq 0 ]; then
    echo "[+] Ejecutando como root"
else
    echo "[-] No eres root. Algunos comandos pueden fallar."
fi

# Verificar si un archivo existe
ARCHIVO="/etc/passwd"
if [ -f "$ARCHIVO" ]; then
    echo "[+] El archivo $ARCHIVO existe"
    echo "    Líneas: $(wc -l < $ARCHIVO)"
else
    echo "[-] El archivo $ARCHIVO no existe"
fi

# Verificar si un directorio existe
DIRECTORIO="/tmp"
if [ -d "$DIRECTORIO" ]; then
    echo "[+] El directorio $DIRECTORIO existe"
else
    echo "[-] El directorio $DIRECTORIO no existe"
fi

# Verificar conectividad
HOST="8.8.8.8"
if ping -c 1 "$HOST" &> /dev/null; then
    echo "[+] Conectividad con $HOST: OK"
else
    echo "[-] Sin conectividad con $HOST"
fi
EOF

chmod +x condicionales.sh
./condicionales.sh
```

### Ejercicio 3.2: Operadores de Comparación

```bash
cat > comparaciones.sh << 'EOF'
#!/bin/bash

NUMERO=50

# Comparaciones numéricas
if [ $NUMERO -eq 50 ]; then echo "Igual a 50"; fi
if [ $NUMERO -ne 100 ]; then echo "No igual a 100"; fi
if [ $NUMERO -gt 25 ]; then echo "Mayor que 25"; fi
if [ $NUMERO -lt 100 ]; then echo "Menor que 100"; fi
if [ $NUMERO -ge 50 ]; then echo "Mayor o igual a 50"; fi
if [ $NUMERO -le 50 ]; then echo "Menor o igual a 50"; fi

# Comparaciones de strings
TEXTO="hacking"
if [ "$TEXTO" = "hacking" ]; then echo "String igual"; fi
if [ "$TEXTO" != "otra" ]; then echo "String diferente"; fi
if [ -z "$VACIA" ]; then echo "Variable vacía"; fi
if [ -n "$TEXTO" ]; then echo "Variable no vacía"; fi

# Operadores de archivo
if [ -e "/etc/passwd" ]; then echo "Archivo existe"; fi
if [ -f "/etc/passwd" ]; then echo "Es archivo regular"; fi
if [ -d "/tmp" ]; then echo "Es directorio"; fi
if [ -r "/etc/passwd" ]; then echo "Es legible"; fi
if [ -w "/tmp" ]; then echo "Es escribible"; fi
if [ -x "/bin/ls" ]; then echo "Es ejecutable"; fi
EOF

chmod +x comparaciones.sh
./comparaciones.sh
```

---

## 🔁 Parte 4: Bucles

### Ejercicio 4.1: Bucle for

```bash
cat > bucle_for.sh << 'EOF'
#!/bin/bash

echo "=== Bucle for ==="

# Iterar sobre lista
echo ""
echo "Iterando sobre lista:"
for fruta in manzana pera naranja; do
    echo "  - $fruta"
done

# Iterar sobre rango
echo ""
echo "Números del 1 al 5:"
for i in {1..5}; do
    echo "  Número: $i"
done

# Iterar sobre archivos
echo ""
echo "Archivos .sh en el directorio:"
for archivo in *.sh; do
    echo "  - $archivo"
done

# Iterar con secuencia
echo ""
echo "Puertos comunes:"
for puerto in 22 80 443 8080; do
    echo "  Puerto: $puerto"
done
EOF

chmod +x bucle_for.sh
./bucle_for.sh
```

### Ejercicio 4.2: Bucle while

```bash
cat > bucle_while.sh << 'EOF'
#!/bin/bash

echo "=== Bucle while ==="

# Contador
CONTADOR=1
while [ $CONTADOR -le 5 ]; do
    echo "Iteración: $CONTADOR"
    ((CONTADOR++))
done

echo ""

# Leer archivo línea por línea
echo "Primeros 3 usuarios del sistema:"
LINEA=0
while IFS=: read -r usuario resto && [ $LINEA -lt 3 ]; do
    echo "  - $usuario"
    ((LINEA++))
done < /etc/passwd
EOF

chmod +x bucle_while.sh
./bucle_while.sh
```

---

## 🛠️ Parte 5: Funciones

### Ejercicio 5.1: Funciones Básicas

```bash
cat > funciones.sh << 'EOF'
#!/bin/bash

#====================================
# Funciones
#====================================

# Función simple
saludar() {
    echo "¡Hola desde una función!"
}

# Función con argumentos
saludar_a() {
    local nombre=$1
    echo "¡Hola, $nombre!"
}

# Función con retorno
es_root() {
    if [ "$(id -u)" -eq 0 ]; then
        return 0    # True
    else
        return 1    # False
    fi
}

# Función que retorna valor
obtener_ip() {
    ip addr show | grep "inet " | grep -v "127.0.0.1" | awk '{print $2}' | cut -d'/' -f1 | head -1
}

#====================================
# Uso de funciones
#====================================

saludar

saludar_a "Pentester"

if es_root; then
    echo "Eres root"
else
    echo "No eres root"
fi

MI_IP=$(obtener_ip)
echo "Mi IP: $MI_IP"
EOF

chmod +x funciones.sh
./funciones.sh
```

---

## 🎯 Parte 6: Scripts de Pentesting

### Ejercicio 6.1: Port Scanner Simple

```bash
cat > port_scanner.sh << 'EOF'
#!/bin/bash
#====================================
# Bootcamp Hacking Ético - Semana 03
# Script: Port Scanner Simple
#
# WHY: Identificar puertos abiertos en un host
# WHAT FOR: Reconocimiento de servicios
# IMPACT: Mapeo de superficie de ataque
#
# Uso: ./port_scanner.sh <ip> [puerto_inicio] [puerto_fin]
#
# ⚠️ ADVERTENCIA: Solo para uso educativo
# en entornos autorizados y controlados.
#====================================

# Colores
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Argumentos
HOST=$1
PUERTO_INICIO=${2:-1}
PUERTO_FIN=${3:-1024}

# Validar
if [ -z "$HOST" ]; then
    echo "Uso: $0 <ip> [puerto_inicio] [puerto_fin]"
    echo "Ejemplo: $0 192.168.1.1 1 100"
    exit 1
fi

echo -e "${YELLOW}======================================${NC}"
echo -e "${YELLOW}  Port Scanner Simple${NC}"
echo -e "${YELLOW}======================================${NC}"
echo ""
echo -e "Host: ${GREEN}$HOST${NC}"
echo -e "Rango: ${GREEN}$PUERTO_INICIO - $PUERTO_FIN${NC}"
echo ""

# Verificar conectividad
if ! ping -c 1 -W 1 "$HOST" &> /dev/null; then
    echo -e "${RED}[-] Host no responde a ping${NC}"
    # Continuamos de todos modos
fi

echo "Escaneando..."
echo ""

# Escanear puertos
for puerto in $(seq $PUERTO_INICIO $PUERTO_FIN); do
    # Timeout de 1 segundo
    timeout 1 bash -c "echo >/dev/tcp/$HOST/$puerto" 2>/dev/null
    if [ $? -eq 0 ]; then
        echo -e "${GREEN}[+] Puerto $puerto: ABIERTO${NC}"
    fi
done

echo ""
echo -e "${YELLOW}Escaneo completado.${NC}"
EOF

chmod +x port_scanner.sh

# Probar (con localhost o tu VM)
echo "Prueba con: ./port_scanner.sh 127.0.0.1 1 100"
```

### Ejercicio 6.2: Enumerador de Usuarios

```bash
cat > enum_users.sh << 'EOF'
#!/bin/bash
#====================================
# Bootcamp Hacking Ético - Semana 03
# Script: Enumerador de Usuarios Local
#
# WHY: Identificar cuentas en el sistema
# WHAT FOR: Post-explotación, movimiento lateral
# IMPACT: Mapeo de usuarios para ataques
#
# Uso: ./enum_users.sh
#
# ⚠️ ADVERTENCIA: Solo para uso educativo
# en entornos autorizados y controlados.
#====================================

echo "========================================"
echo "  Enumeración de Usuarios"
echo "========================================"
echo ""

echo "[+] Usuario actual:"
whoami
id
echo ""

echo "[+] Usuarios con shell válido:"
awk -F: '$7 !~ /nologin|false|sync|shutdown|halt/ {print "    " $1 " -> " $7}' /etc/passwd
echo ""

echo "[+] Usuarios con UID 0 (root):"
awk -F: '$3 == 0 {print "    " $1}' /etc/passwd
echo ""

echo "[+] Usuarios con home en /home:"
awk -F: '$6 ~ /^\/home/ {print "    " $1 " -> " $6}' /etc/passwd
echo ""

echo "[+] Usuarios conectados actualmente:"
who
echo ""

echo "[+] Últimos logins:"
last -5 2>/dev/null || echo "    No disponible"
echo ""

echo "[+] Grupos del usuario actual:"
groups
echo ""

echo "[+] ¿Puedo usar sudo?"
if sudo -l 2>/dev/null | grep -q "(ALL)"; then
    echo "    ¡SÍ! Tienes permisos sudo"
else
    echo "    Ejecuta 'sudo -l' para verificar"
fi

echo ""
echo "========================================"
echo "  Enumeración completada"
echo "========================================"
EOF

chmod +x enum_users.sh
./enum_users.sh
```

### Ejercicio 6.3: Buscador de Credenciales

```bash
cat > find_creds.sh << 'EOF'
#!/bin/bash
#====================================
# Bootcamp Hacking Ético - Semana 03
# Script: Buscador de Credenciales
#
# WHY: Encontrar credenciales hardcodeadas
# WHAT FOR: Escalar privilegios, acceder a servicios
# IMPACT: Acceso a recursos adicionales
#
# Uso: ./find_creds.sh [directorio]
#
# ⚠️ ADVERTENCIA: Solo para uso educativo
# en entornos autorizados y controlados.
#====================================

DIRECTORIO=${1:-.}

echo "========================================"
echo "  Buscador de Credenciales"
echo "========================================"
echo ""
echo "Directorio: $DIRECTORIO"
echo ""

echo "[+] Buscando 'password' en archivos..."
grep -rn --include="*.conf" --include="*.txt" --include="*.sh" --include="*.py" \
    -i "password" "$DIRECTORIO" 2>/dev/null | head -10
echo ""

echo "[+] Buscando 'passwd' en archivos..."
grep -rn --include="*.conf" --include="*.txt" --include="*.sh" \
    -i "passwd" "$DIRECTORIO" 2>/dev/null | head -10
echo ""

echo "[+] Buscando 'secret' en archivos..."
grep -rn --include="*.conf" --include="*.txt" --include="*.env" \
    -i "secret" "$DIRECTORIO" 2>/dev/null | head -10
echo ""

echo "[+] Buscando archivos .env..."
find "$DIRECTORIO" -name "*.env" -type f 2>/dev/null
echo ""

echo "[+] Buscando archivos de configuración..."
find "$DIRECTORIO" -name "*.conf" -o -name "*.cfg" -o -name "*.ini" 2>/dev/null | head -10
echo ""

echo "========================================"
echo "  Búsqueda completada"
echo "========================================"
EOF

chmod +x find_creds.sh
./find_creds.sh ~
```

---

## ✅ Checklist de Completado

- [ ] Crear script con shebang (#!/bin/bash)
- [ ] Usar variables y variables especiales ($1, $#, $@)
- [ ] Implementar condicionales if-else
- [ ] Usar operadores de comparación
- [ ] Crear bucles for y while
- [ ] Definir y usar funciones
- [ ] Crear script de pentesting funcional

---

## 🎓 Desafío Final

Crea un script que:

1. Reciba una IP como argumento
2. Verifique conectividad con ping
3. Escanee los puertos 22, 80, 443
4. Muestre resultados con colores

```bash
# Pista de estructura:
#!/bin/bash
IP=$1
# Validar argumento
# Verificar ping
# Para cada puerto en 22 80 443:
#   Verificar si está abierto
#   Mostrar resultado
```

---

<p align="center">
  <a href="03-busqueda-filtrado.md">← Búsqueda y Filtrado</a> |
  <a href="../3-proyecto/proyecto-entorno-pentesting.md">Siguiente: Proyecto →</a>
</p>
