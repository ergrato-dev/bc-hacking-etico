# 🔍 Ejercicio 03: Búsqueda y Filtrado de Datos

## Objetivo

Dominar las herramientas de búsqueda y procesamiento de texto en Linux.

> **WHY:** Extraer información valiosa de archivos y logs es esencial.  
> **WHAT FOR:** Encontrar credenciales, patrones, datos sensibles.  
> **IMPACT:** Eficiencia en reconocimiento y análisis.

---

## 🎯 Preparación

```bash
# Crear directorio de trabajo
mkdir -p ~/bootcamp-hacking/semana-03/busqueda-lab
cd ~/bootcamp-hacking/semana-03/busqueda-lab

# Crear archivo de prueba con datos
cat > datos.txt << 'EOF'
usuario1:password123:1001:1001:Usuario Uno:/home/usuario1:/bin/bash
usuario2:secret456:1002:1002:Usuario Dos:/home/usuario2:/bin/bash
admin:admin123:1000:1000:Administrador:/home/admin:/bin/bash
root:x:0:0:root:/root:/bin/bash
www-data:x:33:33:www-data:/var/www:/usr/sbin/nologin
mysql:x:27:27:MySQL Server:/var/lib/mysql:/bin/false
test:testpass:1003:1003:Usuario Test:/home/test:/bin/sh
backup:backup789:1004:1004:Backup User:/var/backups:/usr/sbin/nologin
EOF

# Crear log simulado
cat > access.log << 'EOF'
192.168.1.100 - - [08/Dec/2025:10:15:30] "GET /index.html HTTP/1.1" 200 1234
192.168.1.101 - - [08/Dec/2025:10:15:31] "GET /login.php HTTP/1.1" 200 2345
192.168.1.100 - - [08/Dec/2025:10:15:32] "POST /login.php HTTP/1.1" 302 0
10.0.0.50 - - [08/Dec/2025:10:15:33] "GET /admin HTTP/1.1" 403 1024
192.168.1.102 - - [08/Dec/2025:10:15:34] "GET /index.html HTTP/1.1" 200 1234
10.0.0.50 - - [08/Dec/2025:10:15:35] "GET /admin HTTP/1.1" 403 1024
192.168.1.100 - - [08/Dec/2025:10:15:36] "GET /dashboard HTTP/1.1" 200 5678
10.0.0.50 - - [08/Dec/2025:10:15:37] "GET /admin HTTP/1.1" 403 1024
192.168.1.103 - - [08/Dec/2025:10:15:38] "GET /api/users HTTP/1.1" 200 890
192.168.1.100 - - [08/Dec/2025:10:15:39] "GET /logout HTTP/1.1" 302 0
EOF
```

---

## 🔎 Parte 1: grep Básico

### Ejercicio 1.1: Búsquedas Simples

```bash
# Buscar líneas con "bash"
grep "bash" datos.txt

# Buscar líneas con "admin"
grep "admin" datos.txt

# Buscar ignorando mayúsculas
grep -i "ADMIN" datos.txt

# Buscar líneas que NO contengan algo
grep -v "nologin" datos.txt
```

### Ejercicio 1.2: Opciones Útiles

```bash
# Mostrar número de línea
grep -n "admin" datos.txt

# Contar coincidencias
grep -c "bash" datos.txt

# Mostrar solo la coincidencia (no toda la línea)
grep -o "password[0-9]*" datos.txt

# Mostrar contexto
grep -A 2 "admin" datos.txt    # 2 líneas después
grep -B 2 "admin" datos.txt    # 2 líneas antes
grep -C 1 "admin" datos.txt    # 1 línea antes y después
```

### Ejercicio 1.3: Expresiones Regulares

```bash
# Buscar IPs (patrón básico)
grep -E "[0-9]+\.[0-9]+\.[0-9]+\.[0-9]+" access.log

# Buscar errores 403
grep "403" access.log

# Buscar usuarios que empiezan con 'u'
grep "^u" datos.txt

# Buscar líneas que terminan en 'bash'
grep "bash$" datos.txt

# Buscar password seguido de números
grep -E "password[0-9]+" datos.txt

# Buscar múltiples patrones
grep -E "admin|root|backup" datos.txt
```

---

## ✂️ Parte 2: cut y Extracción

### Ejercicio 2.1: Extraer Campos

```bash
# Extraer primer campo (usuario)
cut -d ':' -f 1 datos.txt

# Extraer usuario y contraseña
cut -d ':' -f 1,2 datos.txt

# Extraer usuario y shell
cut -d ':' -f 1,7 datos.txt

# Extraer campos 1 al 3
cut -d ':' -f 1-3 datos.txt
```

### Ejercicio 2.2: Extraer de Logs

```bash
# Extraer IPs del log (primer campo, delimitador espacio)
cut -d ' ' -f 1 access.log

# Extraer método HTTP (campo 6)
cut -d ' ' -f 6 access.log

# Extraer código de respuesta (campo 9)
cut -d ' ' -f 9 access.log

# Combinar extracción: IP y código de respuesta
cut -d ' ' -f 1,9 access.log
```

---

## 🔧 Parte 3: awk Avanzado

### Ejercicio 3.1: Imprimir Columnas

```bash
# Primera columna
awk -F ':' '{print $1}' datos.txt

# Columnas 1 y 2
awk -F ':' '{print $1, $2}' datos.txt

# Con formato personalizado
awk -F ':' '{print "Usuario: " $1 " - Password: " $2}' datos.txt

# Última columna
awk -F ':' '{print $NF}' datos.txt
```

### Ejercicio 3.2: Filtros con Condiciones

```bash
# Usuarios con UID >= 1000
awk -F ':' '$3 >= 1000 {print $1, $3}' datos.txt

# Usuarios con shell /bin/bash
awk -F ':' '$7 == "/bin/bash" {print $1}' datos.txt

# Usuarios SIN shell válido (nologin o false)
awk -F ':' '$7 ~ /nologin|false/ {print $1}' datos.txt

# Usuarios CON shell válido
awk -F ':' '$7 !~ /nologin|false/ {print $1}' datos.txt
```

### Ejercicio 3.3: Análisis de Logs

```bash
# Contar requests por IP
awk '{print $1}' access.log | sort | uniq -c | sort -rn

# Mostrar solo IPs con más de 2 requests
awk '{print $1}' access.log | sort | uniq -c | sort -rn | awk '$1 > 2'

# Contar por código de respuesta
awk '{print $9}' access.log | sort | uniq -c

# Encontrar requests con error 403
awk '$9 == 403 {print $1, $7}' access.log
```

---

## 📝 Parte 4: sed para Transformar

### Ejercicio 4.1: Reemplazar Texto

```bash
# Reemplazar 'password' por 'REDACTED'
sed 's/password/REDACTED/' datos.txt

# Reemplazar todas las ocurrencias (g = global)
sed 's/[0-9]\+/XXX/g' datos.txt

# Guardar cambios en archivo
sed -i 's/password/REDACTED/g' datos.txt.backup
```

### Ejercicio 4.2: Eliminar y Extraer

```bash
# Restaurar datos.txt primero
cat > datos.txt << 'EOF'
usuario1:password123:1001:1001:Usuario Uno:/home/usuario1:/bin/bash
usuario2:secret456:1002:1002:Usuario Dos:/home/usuario2:/bin/bash
admin:admin123:1000:1000:Administrador:/home/admin:/bin/bash
root:x:0:0:root:/root:/bin/bash
www-data:x:33:33:www-data:/var/www:/usr/sbin/nologin
mysql:x:27:27:MySQL Server:/var/lib/mysql:/bin/false
test:testpass:1003:1003:Usuario Test:/home/test:/bin/sh
backup:backup789:1004:1004:Backup User:/var/backups:/usr/sbin/nologin
EOF

# Eliminar líneas con 'nologin'
sed '/nologin/d' datos.txt

# Mostrar solo líneas 2-4
sed -n '2,4p' datos.txt

# Mostrar línea específica
sed -n '3p' datos.txt
```

---

## 🔀 Parte 5: Pipes y Combinaciones

### Ejercicio 5.1: Pipelines Simples

```bash
# Extraer usuarios con bash y ordenar
grep "bash" datos.txt | cut -d ':' -f 1 | sort

# Contar usuarios por tipo de shell
cut -d ':' -f 7 datos.txt | sort | uniq -c

# Top 3 IPs por número de requests
awk '{print $1}' access.log | sort | uniq -c | sort -rn | head -3
```

### Ejercicio 5.2: Análisis Complejo

```bash
# Encontrar IPs que accedieron a /admin
grep "/admin" access.log | awk '{print $1}' | sort -u

# Contar intentos de acceso a /admin por IP
grep "/admin" access.log | awk '{print $1}' | sort | uniq -c

# Extraer credenciales (usuario:password) de datos
awk -F ':' '{print $1":"$2}' datos.txt | grep -v ":x"
```

### Ejercicio 5.3: Script de Análisis de Log

```bash
# Crear script de análisis
cat > analizar_log.sh << 'EOF'
#!/bin/bash
#====================================
# Bootcamp Hacking Ético - Semana 03
# Script: Análisis básico de access log
#
# WHY: Automatizar análisis de logs
# WHAT FOR: Identificar patrones sospechosos
# IMPACT: Detección rápida de ataques
#
# Uso: ./analizar_log.sh <archivo_log>
#
# ⚠️ ADVERTENCIA: Solo para uso educativo
# en entornos autorizados y controlados.
#====================================

LOG=$1

if [ -z "$LOG" ]; then
    echo "Uso: $0 <archivo_log>"
    exit 1
fi

echo "=== ANÁLISIS DE LOG: $LOG ==="
echo ""

echo "[+] Total de requests:"
wc -l < "$LOG"
echo ""

echo "[+] Top 5 IPs:"
awk '{print $1}' "$LOG" | sort | uniq -c | sort -rn | head -5
echo ""

echo "[+] Códigos de respuesta:"
awk '{print $9}' "$LOG" | sort | uniq -c | sort -rn
echo ""

echo "[+] Posibles ataques (403):"
grep " 403 " "$LOG" | awk '{print $1, $7}' | sort | uniq -c
echo ""

echo "[+] Recursos más solicitados:"
awk '{print $7}' "$LOG" | sort | uniq -c | sort -rn | head -5
EOF

chmod +x analizar_log.sh
./analizar_log.sh access.log
```

---

## 🎯 Parte 6: Escenario Real

### Ejercicio 6.1: Analizar /etc/passwd

```bash
# Usuarios con shell válido
awk -F ':' '$7 !~ /nologin|false|sync|shutdown|halt/' /etc/passwd | cut -d ':' -f 1

# Usuarios con UID 0 (potenciales backdoors)
awk -F ':' '$3 == 0 {print $1}' /etc/passwd

# Usuarios con home en /home
awk -F ':' '$6 ~ /^\/home/ {print $1, $6}' /etc/passwd
```

### Ejercicio 6.2: Buscar Credenciales

```bash
# Crear archivos de prueba con "credenciales"
mkdir -p ~/bootcamp-hacking/semana-03/busqueda-lab/configs

cat > configs/database.conf << 'EOF'
[database]
host = localhost
port = 3306
user = dbadmin
password = SuperSecret123!
database = production
EOF

cat > configs/backup.sh << 'EOF'
#!/bin/bash
# Backup script
MYSQL_USER=backup
MYSQL_PASS=backup2025
mysqldump -u $MYSQL_USER -p$MYSQL_PASS database > backup.sql
EOF

# Buscar credenciales
grep -rn "password\|passwd\|pass\|secret" configs/
grep -rn "PASS\|PASSWORD\|SECRET" configs/

# Buscar patrones de contraseñas
grep -rE "(password|passwd|pass|pwd)\s*[=:]\s*\S+" configs/
```

---

## ✅ Checklist de Completado

- [ ] Usar grep con opciones -i, -v, -n, -c, -E
- [ ] Usar expresiones regulares básicas
- [ ] Extraer campos con cut -d -f
- [ ] Procesar datos con awk
- [ ] Transformar texto con sed
- [ ] Combinar comandos con pipes
- [ ] Crear script de análisis

---

## 🎓 Desafío Final

Usando el archivo `access.log`:

1. ¿Cuántos requests diferentes hizo cada IP?
2. ¿Qué IP tiene más errores 403?
3. ¿Cuáles son los 3 recursos más solicitados?
4. Crea un one-liner que muestre solo IPs sospechosas (más de 2 errores 403)

```bash
# Soluciones:
# 1
awk '{print $1}' access.log | sort | uniq -c

# 2
grep " 403 " access.log | awk '{print $1}' | sort | uniq -c | sort -rn | head -1

# 3
awk '{print $7}' access.log | sort | uniq -c | sort -rn | head -3

# 4
grep " 403 " access.log | awk '{print $1}' | sort | uniq -c | awk '$1 > 2 {print $2}'
```

---

<p align="center">
  <a href="02-permisos-practica.md">← Permisos</a> |
  <a href="04-scripting-bash.md">Siguiente: Scripting Bash →</a>
</p>
