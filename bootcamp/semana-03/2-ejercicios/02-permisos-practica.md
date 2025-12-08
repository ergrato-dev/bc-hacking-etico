# 🔐 Ejercicio 02: Permisos en Práctica

## Objetivo

Practicar la gestión de permisos y encontrar archivos con permisos peligrosos.

> **WHY:** Los permisos mal configurados son vectores de escalada.  
> **WHAT FOR:** Identificar y explotar configuraciones inseguras.  
> **IMPACT:** Escalar de usuario normal a root.

---

## 🎯 Preparación

```bash
# Crear directorio de trabajo
mkdir -p ~/bootcamp-hacking/semana-03/permisos-lab
cd ~/bootcamp-hacking/semana-03/permisos-lab
```

---

## 📊 Parte 1: Entender Permisos

### Ejercicio 1.1: Leer Permisos

```bash
# Crear archivos de prueba
touch archivo1.txt archivo2.txt archivo3.txt
mkdir directorio1 directorio2

# Ver permisos
ls -la

# Interpretar la salida
# -rw-r--r-- 1 kali kali 0 Dec 8 10:00 archivo1.txt
# │└┬┘└┬┘└┬┘
# │ │  │  └── Otros: r-- (4)
# │ │  └───── Grupo: r-- (4)
# │ └──────── Usuario: rw- (6)
# └────────── Tipo: - (archivo regular)

# Pregunta: ¿Cuál es el permiso numérico de los archivos creados?
```

### Ejercicio 1.2: Ver Permisos de Sistema

```bash
# Permisos de /etc/passwd
ls -la /etc/passwd
# ¿Por qué es legible por todos?

# Permisos de /etc/shadow
ls -la /etc/shadow
# ¿Por qué NO es legible por todos?

# Permisos de /tmp
ls -la / | grep tmp
# ¿Qué significa la 't' al final?

# Permisos de ejecutables
ls -la /usr/bin/passwd
# ¿Qué significa la 's' en lugar de 'x'?
```

---

## ⚙️ Parte 2: Modificar Permisos con chmod

### Ejercicio 2.1: Notación Numérica

```bash
cd ~/bootcamp-hacking/semana-03/permisos-lab

# Crear script de prueba
echo '#!/bin/bash' > script.sh
echo 'echo "Hola desde el script"' >> script.sh

# Intentar ejecutar (fallará)
./script.sh
# bash: ./script.sh: Permission denied

# Ver permisos actuales
ls -la script.sh

# Agregar permiso de ejecución
chmod 755 script.sh

# Verificar y ejecutar
ls -la script.sh
./script.sh
```

### Ejercicio 2.2: Práctica de Permisos Numéricos

```bash
# Crear archivos de práctica
touch publico.txt privado.txt compartido.txt

# Permiso 644 (rw-r--r--) - lectura para todos
chmod 644 publico.txt
ls -la publico.txt

# Permiso 600 (rw-------) - solo propietario
chmod 600 privado.txt
ls -la privado.txt

# Permiso 664 (rw-rw-r--) - grupo puede escribir
chmod 664 compartido.txt
ls -la compartido.txt

# Permiso 777 (rwxrwxrwx) - ⚠️ PELIGROSO
chmod 777 publico.txt
ls -la publico.txt
# ¡Nunca uses 777 en producción!

# Restaurar
chmod 644 publico.txt
```

### Ejercicio 2.3: Notación Simbólica

```bash
# Crear nuevo archivo
touch simbolico.txt
ls -la simbolico.txt

# Agregar execute al usuario
chmod u+x simbolico.txt
ls -la simbolico.txt

# Quitar write al grupo
chmod g-w simbolico.txt
ls -la simbolico.txt

# Quitar todo a otros
chmod o-rwx simbolico.txt
ls -la simbolico.txt

# Agregar read a todos
chmod a+r simbolico.txt
ls -la simbolico.txt

# Establecer permisos exactos
chmod u=rwx,g=rx,o= simbolico.txt
ls -la simbolico.txt
```

---

## 👤 Parte 3: Propietarios

### Ejercicio 3.1: Ver Propietarios

```bash
# Ver propietario de archivos del sistema
ls -la /etc/passwd
# -rw-r--r-- 1 root root 2784 Dec 8 /etc/passwd
#              │    │
#              │    └── Grupo propietario
#              └─────── Usuario propietario

# Ver propietario de archivos en home
ls -la ~
```

### Ejercicio 3.2: Cambiar Propietarios (requiere root)

```bash
# Crear archivo como usuario normal
touch cambiar_owner.txt
ls -la cambiar_owner.txt

# Intentar cambiar propietario (fallará sin sudo)
chown root cambiar_owner.txt
# chown: changing ownership of 'cambiar_owner.txt': Operation not permitted

# Con sudo
sudo chown root cambiar_owner.txt
ls -la cambiar_owner.txt

# Cambiar usuario y grupo
sudo chown root:root cambiar_owner.txt
ls -la cambiar_owner.txt

# Devolver a tu usuario
sudo chown kali:kali cambiar_owner.txt
```

---

## ⚡ Parte 4: Permisos Especiales

### Ejercicio 4.1: Sticky Bit

```bash
# Ver sticky bit en /tmp
ls -la / | grep tmp
# drwxrwxrwt  <- La 't' indica sticky bit

# ¿Qué hace? En /tmp cualquiera puede escribir,
# pero solo el propietario puede borrar sus archivos

# Crear directorio con sticky bit
mkdir sticky_test
chmod 1777 sticky_test
ls -la | grep sticky_test
```

### Ejercicio 4.2: SUID (Set User ID)

```bash
# Buscar archivos con SUID
find /usr/bin -perm -4000 2>/dev/null

# Ver el SUID de passwd
ls -la /usr/bin/passwd
# -rwsr-xr-x  <- La 's' en lugar de 'x' indica SUID
# Esto permite que usuarios normales cambien su contraseña
# aunque /etc/shadow solo es escribible por root

# ⚠️ NO hagas esto, solo demostración de cómo se establece:
# chmod u+s programa
# chmod 4755 programa
```

### Ejercicio 4.3: Encontrar Binarios SUID

```bash
# WHY: Los SUID mal configurados permiten escalada de privilegios
# WHAT FOR: Identificar vectores de ataque
# IMPACT: Obtener shell como root

# Buscar todos los SUID del sistema
find / -perm -4000 -type f 2>/dev/null

# Buscar SUID de root específicamente
find / -user root -perm -4000 -type f 2>/dev/null

# Guardar lista para análisis
find / -perm -4000 -type f 2>/dev/null > ~/suid_files.txt
cat ~/suid_files.txt
```

---

## 🔍 Parte 5: Encontrar Permisos Peligrosos

### Ejercicio 5.1: Archivos Escribibles

```bash
# Archivos escribibles por todos en /etc
find /etc -perm -002 -type f 2>/dev/null

# Archivos escribibles por mi grupo
find / -group $(id -gn) -perm -020 -type f 2>/dev/null | head -10

# Directorios escribibles por todos (además de /tmp)
find / -perm -002 -type d 2>/dev/null | grep -v "proc\|sys"
```

### Ejercicio 5.2: Configuraciones Legibles

```bash
# Buscar archivos de configuración con passwords
grep -r "password" /etc/ 2>/dev/null | head -10

# Buscar archivos de configuración legibles
find /etc -readable -type f -name "*.conf" 2>/dev/null | head -10
```

### Ejercicio 5.3: Simulación de Vulnerabilidad

```bash
# Crear script "vulnerable" con SUID
cd ~/bootcamp-hacking/semana-03/permisos-lab

cat > vulnerable_script.sh << 'EOF'
#!/bin/bash
# Este script simula una vulnerabilidad SUID
echo "Ejecutando como: $(whoami)"
echo "UID efectivo: $(id -u)"
# Un atacante podría explotar esto si el script
# ejecuta comandos del usuario sin sanitizar
EOF

chmod 755 vulnerable_script.sh

# Ejecutar
./vulnerable_script.sh

# Nota: Para que sea realmente SUID, necesitarías:
# sudo chown root vulnerable_script.sh
# sudo chmod u+s vulnerable_script.sh
# Pero bash ignora SUID por seguridad
```

---

## ✅ Checklist de Completado

- [ ] Interpretar permisos rwx correctamente
- [ ] Usar chmod con notación numérica (755, 644, 600)
- [ ] Usar chmod con notación simbólica (u+x, g-w, o-rwx)
- [ ] Entender chown para cambiar propietarios
- [ ] Identificar sticky bit, SUID, SGID
- [ ] Buscar archivos SUID con find
- [ ] Encontrar archivos con permisos peligrosos

---

## 🎓 Desafío Final

Responde estas preguntas:

1. ¿Cuántos archivos SUID hay en el sistema?
2. ¿Hay algún archivo en /etc escribible por tu usuario?
3. ¿Qué binarios SUID podrían ser explotables? (investiga GTFOBins)

```bash
# Respuestas:
find / -perm -4000 -type f 2>/dev/null | wc -l
find /etc -writable -type f 2>/dev/null
# Para GTFOBins, buscar los SUID en: https://gtfobins.github.io/
```

---

<p align="center">
  <a href="01-navegacion-archivos.md">← Navegación</a> |
  <a href="03-busqueda-filtrado.md">Siguiente: Búsqueda y Filtrado →</a>
</p>
