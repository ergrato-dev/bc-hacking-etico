# 🐉 Ejercicio 02: Instalar Kali Linux

## Objetivo

Descargar, instalar y configurar Kali Linux como máquina virtual para nuestro laboratorio de hacking ético.

> **WHY:** Kali Linux es la distribución estándar para pentesting.  
> **WHAT FOR:** Tener acceso a +600 herramientas de seguridad preinstaladas.  
> **IMPACT:** Entorno profesional listo para practicar.

---

## 📋 ¿Qué es Kali Linux?

```
┌─────────────────────────────────────────────────────────────────┐
│                        KALI LINUX                               │
├─────────────────────────────────────────────────────────────────┤
│  • Distribución basada en Debian                                │
│  • Mantenida por Offensive Security                             │
│  • +600 herramientas de pentesting preinstaladas                │
│  • Actualizaciones rolling release                              │
│  • Estándar de la industria en seguridad ofensiva               │
└─────────────────────────────────────────────────────────────────┘
```

---

## 📥 Opción 1: Imagen Pre-configurada (Recomendada)

La forma más rápida es descargar la imagen de VM ya preparada.

### Paso 1: Descargar la Imagen

1. Ir a [kali.org/get-kali/#kali-virtual-machines](https://www.kali.org/get-kali/#kali-virtual-machines)
2. Seleccionar **"VirtualBox"** (64-bit)
3. Descargar el archivo `.7z` o `.ova`

```
Tamaño aproximado: 3-4 GB comprimido
Credenciales por defecto: kali / kali
```

### Paso 2: Importar en VirtualBox

```
1. Abrir VirtualBox
2. Archivo > Importar servicio virtualizado
3. Seleccionar el archivo .ova descargado
4. Revisar configuración:
   - RAM: Mínimo 2GB (recomendado 4GB)
   - CPUs: Mínimo 2 (recomendado 4)
5. Clic en "Importar"
6. Esperar a que termine (5-10 minutos)
```

### Paso 3: Configurar la VM

Antes de iniciar, ajustar configuración:

```
Clic derecho en la VM > Configuración

┌─ Sistema ─────────────────────────────────┐
│  Placa base:                              │
│    - Memoria: 4096 MB (4GB)               │
│    - Orden arranque: Disco duro           │
│                                           │
│  Procesador:                              │
│    - CPUs: 2-4                            │
│    - Habilitar PAE/NX: ✅                 │
└───────────────────────────────────────────┘

┌─ Pantalla ────────────────────────────────┐
│  - Memoria de video: 128 MB               │
│  - Controlador gráfico: VMSVGA            │
│  - Aceleración 3D: ✅ (opcional)          │
└───────────────────────────────────────────┘

┌─ Red ─────────────────────────────────────┐
│  Adaptador 1:                             │
│    - Conectado a: NAT (por ahora)         │
└───────────────────────────────────────────┘
```

---

## 📀 Opción 2: Instalación desde ISO

Para una instalación personalizada.

### Paso 1: Descargar ISO

1. Ir a [kali.org/get-kali/#kali-installer-images](https://www.kali.org/get-kali/#kali-installer-images)
2. Descargar **"Installer"** (64-bit)
3. Tamaño: ~4 GB

### Paso 2: Crear Nueva VM

```
En VirtualBox:
1. Clic en "Nueva"
2. Configurar:
   - Nombre: Kali-Linux
   - Carpeta: (dejar por defecto)
   - Tipo: Linux
   - Versión: Debian (64-bit)
3. Clic en "Siguiente"
```

### Paso 3: Configurar Hardware

```
┌─ Memoria ─────────────────────────────────┐
│  RAM: 4096 MB (4 GB)                      │
└───────────────────────────────────────────┘

┌─ Disco Duro ──────────────────────────────┐
│  • Crear disco virtual ahora              │
│  • VDI (VirtualBox Disk Image)            │
│  • Reservado dinámicamente                │
│  • Tamaño: 80 GB                          │
└───────────────────────────────────────────┘
```

### Paso 4: Montar ISO

```
Configuración > Almacenamiento:
1. Clic en el icono de CD vacío
2. Clic en el icono de CD a la derecha
3. Seleccionar "Elegir un archivo de disco"
4. Seleccionar el ISO de Kali descargado
```

### Paso 5: Instalar Kali

```
1. Iniciar la VM
2. Seleccionar "Graphical Install"
3. Seguir el asistente:
   - Idioma: Español
   - País: (tu país)
   - Teclado: Español
   - Hostname: kali
   - Dominio: (vacío)
   - Usuario: kali
   - Password: (elige uno seguro)
   - Zona horaria: (tu zona)
   - Particionado: Guiado - usar disco completo
   - Esquema: Todos los ficheros en una partición
4. Instalar GRUB: Sí, en /dev/sda
5. Completar instalación y reiniciar
```

---

## 🔧 Configuración Post-Instalación

### 1. Primer Login

```
Usuario: kali
Password: kali (o el que configuraste)
```

### 2. Actualizar el Sistema

```bash
# WHY: Las herramientas de seguridad se actualizan constantemente
# WHAT FOR: Tener las últimas versiones y parches de seguridad
# IMPACT: Herramientas funcionales y vulnerabilidades corregidas

# Abrir terminal (Ctrl+Alt+T) y ejecutar:
sudo apt update && sudo apt full-upgrade -y

# Esto puede tomar 15-30 minutos
```

### 3. Instalar Guest Additions

```bash
# WHY: Mejora la integración con VirtualBox
# WHAT FOR: Pantalla completa, clipboard compartido, carpetas compartidas
# IMPACT: Mejor experiencia de uso

# Insertar CD de Guest Additions:
# Dispositivos > Insertar imagen de CD de Guest Additions

# Instalar:
sudo apt install -y virtualbox-guest-x11
sudo reboot
```

### 4. Configurar Resolución de Pantalla

```bash
# Después de Guest Additions:
# Vista > Pantalla virtual 1 > Elegir resolución

# O automático:
# Vista > Modo pantalla completa (Host+F)
```

### 5. Cambiar Password por Defecto

```bash
# ⚠️ IMPORTANTE: Cambiar el password por defecto
passwd
# Ingresar password actual: kali
# Ingresar nuevo password: (tu password seguro)
```

---

## 🔒 Configuración de Seguridad

### Cambiar Claves SSH (Importante)

```bash
# WHY: Las claves SSH por defecto son conocidas públicamente
# WHAT FOR: Evitar que alguien se conecte a nuestra VM
# IMPACT: Seguridad básica del sistema

# Regenerar claves SSH
sudo rm /etc/ssh/ssh_host_*
sudo dpkg-reconfigure openssh-server
sudo systemctl restart ssh
```

### Crear Usuario Adicional (Opcional)

```bash
# Crear usuario no-root para uso diario
sudo adduser pentester
sudo usermod -aG sudo pentester
```

---

## 🛠️ Herramientas Incluidas en Kali

### Categorías Principales

| Categoría                  | Ejemplos                    | Uso              |
| -------------------------- | --------------------------- | ---------------- |
| **Information Gathering**  | nmap, maltego, recon-ng     | Reconocimiento   |
| **Vulnerability Analysis** | nikto, nessus, openvas      | Escaneo de vulns |
| **Web Applications**       | burpsuite, sqlmap, wpscan   | Hacking web      |
| **Password Attacks**       | john, hashcat, hydra        | Cracking         |
| **Wireless**               | aircrack-ng, wifite, kismet | WiFi hacking     |
| **Exploitation**           | metasploit, searchsploit    | Explotación      |
| **Sniffing & Spoofing**    | wireshark, ettercap         | Análisis de red  |
| **Post Exploitation**      | mimikatz, empire            | Post-explotación |
| **Forensics**              | autopsy, binwalk            | Análisis forense |

### Verificar Herramientas

```bash
# Ver menú de herramientas
# Aplicaciones > (categorías de Kali)

# Verificar algunas herramientas:
nmap --version
msfconsole -v
burpsuite --help
```

---

## 📸 Crear Snapshot

```
⚠️ IMPORTANTE: Crear un snapshot de la instalación limpia

En VirtualBox:
1. Clic derecho en la VM
2. Instantáneas > Tomar
3. Nombre: "Instalación Limpia"
4. Descripción: "Kali recién instalado y actualizado"
```

Esto permite volver a este estado si algo sale mal.

---

## 🔍 Solución de Problemas

### Problema: Pantalla negra al iniciar

```
Solución:
1. Configuración > Pantalla
2. Cambiar controlador gráfico a VBoxVGA
3. Deshabilitar aceleración 3D
```

### Problema: Teclado no responde

```
Solución:
1. Entrada > Teclado > Configuración
2. Verificar que el layout sea correcto
```

### Problema: Sin conexión a internet

```bash
# Verificar adaptador de red
ip addr

# Si no hay IP, reiniciar networking
sudo systemctl restart NetworkManager

# Verificar configuración en VirtualBox
# Red > Adaptador 1 > NAT
```

### Problema: Muy lento

```
Solución:
1. Aumentar RAM a 4GB+
2. Aumentar CPUs a 2+
3. Habilitar VT-x/AMD-V en BIOS
4. Instalar Guest Additions
```

---

## 🎯 Checklist de Completado

- [ ] Kali Linux instalado o importado
- [ ] Sistema actualizado (`apt update && apt upgrade`)
- [ ] Guest Additions instalados
- [ ] Password por defecto cambiado
- [ ] Claves SSH regeneradas
- [ ] Snapshot de instalación limpia creado
- [ ] Conexión a internet funcionando
- [ ] Terminal abre correctamente (Ctrl+Alt+T)

---

## ⏭️ Siguiente Paso

Una vez completado, continúa con:
**[03-configurar-red.md](03-configurar-red.md)** - Configuración de red en VirtualBox

---

<p align="center">
  <a href="01-instalar-virtualbox.md">← Anterior</a> |
  <a href="03-configurar-red.md">Siguiente: Configurar Red →</a>
</p>
