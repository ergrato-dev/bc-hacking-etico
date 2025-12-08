# 🧭 Ejercicio 01: Navegación del Sistema de Archivos

## Objetivo

Practicar la navegación y exploración del sistema de archivos de Linux.

> **WHY:** Conocer la estructura del sistema es fundamental para pentesting.  
> **WHAT FOR:** Localizar archivos críticos rápidamente.  
> **IMPACT:** Eficiencia en reconocimiento post-explotación.

---

## 🎯 Preparación

Abre una terminal en tu Kali Linux. Todos los ejercicios se realizan en la terminal.

---

## 📁 Parte 1: Navegación Básica

### Ejercicio 1.1: Ubicación Actual

```bash
# ¿Dónde estás ahora?
pwd

# Resultado esperado: /home/kali (o tu usuario)
```

### Ejercicio 1.2: Explorar la Raíz

```bash
# Ir a la raíz del sistema
cd /

# Ver contenido
ls -la

# Pregunta: ¿Cuántos directorios ves en la raíz?
# Anota los más importantes: bin, etc, home, var, tmp, root
```

### Ejercicio 1.3: Navegación con cd

Practica estos comandos en secuencia:

```bash
# Ir a /etc
cd /etc
pwd

# Ir a tu home
cd ~
pwd

# Volver al directorio anterior
cd -
pwd

# Subir un nivel
cd ..
pwd

# Subir dos niveles
cd ../..
pwd
```

**Pregunta:** ¿Dónde terminaste después de `cd ../..` desde `/etc`?

---

## 📋 Parte 2: Listado de Archivos

### Ejercicio 2.1: Opciones de ls

```bash
# Ir a /etc
cd /etc

# Listado simple
ls

# Listado largo
ls -l

# Incluir archivos ocultos
ls -la

# Tamaños legibles
ls -lah

# Ordenado por tamaño
ls -lahS

# Ordenado por tiempo (más recientes primero)
ls -laht

# Ordenado por tiempo (más antiguos primero)
ls -lahtr
```

**Tarea:** Encuentra el archivo más grande en `/etc` usando `ls -lahS | head -5`

### Ejercicio 2.2: Explorar Directorios Importantes

```bash
# Explorar /home
ls -la /home

# Explorar tu home
ls -la ~

# Explorar archivos ocultos en home
ls -la ~ | grep "^\."

# Explorar /tmp
ls -la /tmp

# Explorar /var/log
ls -la /var/log
```

---

## 🔍 Parte 3: Examinar Archivos

### Ejercicio 3.1: Ver Contenido de Archivos

```bash
# Ver /etc/passwd completo
cat /etc/passwd

# Ver solo las primeras 10 líneas
head -10 /etc/passwd

# Ver solo las últimas 5 líneas
tail -5 /etc/passwd

# Ver con navegación (q para salir)
less /etc/passwd
```

### Ejercicio 3.2: Contar Usuarios

```bash
# ¿Cuántas líneas tiene /etc/passwd? (cada línea = un usuario)
wc -l /etc/passwd

# ¿Cuántos usuarios tienen shell bash?
grep "/bin/bash" /etc/passwd | wc -l

# Listar esos usuarios
grep "/bin/bash" /etc/passwd
```

### Ejercicio 3.3: Extraer Información

```bash
# Extraer solo nombres de usuario
cut -d ':' -f 1 /etc/passwd

# Extraer usuario y shell
cut -d ':' -f 1,7 /etc/passwd

# Usuarios con UID >= 1000 (usuarios reales)
awk -F ':' '$3 >= 1000 {print $1, $3}' /etc/passwd
```

---

## 📂 Parte 4: Crear Estructura de Directorios

### Ejercicio 4.1: Crear Directorios de Trabajo

```bash
# Ir a home
cd ~

# Crear estructura para el bootcamp
mkdir -p bootcamp-hacking/{semana-{01..16},herramientas,reportes,scripts}

# Verificar
ls -la bootcamp-hacking/

# Crear subdirectorios
mkdir -p bootcamp-hacking/semana-03/{teoria,practicas,notas}

# Ver árbol (instalar tree si no está)
sudo apt install tree -y
tree bootcamp-hacking/
```

### Ejercicio 4.2: Crear y Manipular Archivos

```bash
# Ir al directorio de prácticas
cd ~/bootcamp-hacking/semana-03/practicas

# Crear archivos vacíos
touch archivo1.txt archivo2.txt archivo3.txt

# Crear archivo con contenido
echo "Este es mi primer archivo" > primer_archivo.txt

# Agregar más contenido
echo "Segunda línea" >> primer_archivo.txt
echo "Tercera línea" >> primer_archivo.txt

# Ver contenido
cat primer_archivo.txt

# Copiar archivo
cp primer_archivo.txt copia_archivo.txt

# Renombrar archivo
mv archivo1.txt renombrado.txt

# Verificar
ls -la
```

---

## 🔗 Parte 5: Enlaces

### Ejercicio 5.1: Enlaces Simbólicos

```bash
# Crear enlace simbólico a /var/log
ln -s /var/log ~/bootcamp-hacking/logs

# Verificar
ls -la ~/bootcamp-hacking/logs

# Usar el enlace
ls -la ~/bootcamp-hacking/logs/auth.log
```

### Ejercicio 5.2: Diferencia Hard vs Symbolic

```bash
cd ~/bootcamp-hacking/semana-03/practicas

# Crear archivo original
echo "Contenido original" > original.txt

# Crear hard link
ln original.txt hardlink.txt

# Crear symbolic link
ln -s original.txt symlink.txt

# Ver inodos (hard link tiene mismo inodo)
ls -li original.txt hardlink.txt symlink.txt

# ¿Qué pasa si borramos el original?
rm original.txt
cat hardlink.txt     # ¿Funciona?
cat symlink.txt      # ¿Funciona?
```

---

## 🎯 Parte 6: Búsqueda de Archivos

### Ejercicio 6.1: Usando find

```bash
# Buscar archivos .conf en /etc
find /etc -name "*.conf" 2>/dev/null | head -10

# Buscar archivos modificados en las últimas 24 horas
find /var/log -mtime -1 2>/dev/null

# Buscar archivos mayores a 10MB
find / -size +10M -type f 2>/dev/null | head -10

# Buscar directorios en /home
find /home -type d 2>/dev/null
```

### Ejercicio 6.2: Usando locate

```bash
# Actualizar base de datos
sudo updatedb

# Buscar archivos passwd
locate passwd

# Buscar archivos de configuración de ssh
locate sshd_config
```

---

## ✅ Checklist de Completado

- [ ] Navegar con cd (absoluto y relativo)
- [ ] Usar las diferentes opciones de ls
- [ ] Examinar archivos con cat, head, tail, less
- [ ] Crear estructura de directorios con mkdir -p
- [ ] Crear, copiar, mover y renombrar archivos
- [ ] Crear enlaces simbólicos
- [ ] Buscar archivos con find y locate

---

## 🎓 Desafío Final

Encuentra las respuestas a estas preguntas:

1. ¿Cuántos usuarios tienen `/bin/bash` como shell?
2. ¿Cuál es el archivo más grande en `/var/log`?
3. ¿Cuántos archivos `.conf` hay en `/etc`?
4. ¿Qué archivos en `/etc` fueron modificados hoy?

```bash
# Pistas:
grep "/bin/bash" /etc/passwd | wc -l
ls -lahS /var/log | head -5
find /etc -name "*.conf" 2>/dev/null | wc -l
find /etc -mtime -1 -type f 2>/dev/null
```

---

<p align="center">
  <a href="../1-teoria/04-administracion-sistema.md">← Teoría</a> |
  <a href="02-permisos-practica.md">Siguiente: Permisos →</a>
</p>
