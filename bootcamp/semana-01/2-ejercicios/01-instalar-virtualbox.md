# 💻 Ejercicio 01: Instalar VirtualBox

## Objetivo

Instalar y configurar VirtualBox como plataforma de virtualización para nuestro laboratorio de hacking ético.

> **WHY:** Necesitamos un entorno aislado para practicar sin riesgo.  
> **WHAT FOR:** Crear máquinas virtuales seguras para el bootcamp.  
> **IMPACT:** Base fundamental para todo el laboratorio de prácticas.

---

## 📋 Requisitos Previos

| Requisito          | Mínimo                | Recomendado   |
| ------------------ | --------------------- | ------------- |
| **RAM**            | 8 GB                  | 16 GB         |
| **Disco**          | 50 GB libres          | 100 GB libres |
| **CPU**            | 4 cores               | 8 cores       |
| **Virtualización** | VT-x/AMD-V habilitado | -             |

### Verificar Virtualización en BIOS

La virtualización debe estar habilitada en tu BIOS/UEFI:

- **Intel:** VT-x (Intel Virtualization Technology)
- **AMD:** AMD-V (SVM Mode)

---

## 🐧 Instalación en Linux

### Ubuntu/Debian

```bash
# WHY: Actualizamos repos para obtener la versión más reciente
# WHAT FOR: Evitar problemas de dependencias desactualizadas
# IMPACT: Instalación limpia y sin conflictos

# 1. Actualizar repositorios
sudo apt update && sudo apt upgrade -y

# 2. Instalar dependencias
sudo apt install -y wget curl gpg

# 3. Agregar repositorio oficial de VirtualBox
wget -O- https://www.virtualbox.org/download/oracle_vbox_2016.asc | \
    sudo gpg --dearmor --yes --output /usr/share/keyrings/oracle-virtualbox-2016.gpg

echo "deb [arch=amd64 signed-by=/usr/share/keyrings/oracle-virtualbox-2016.gpg] \
    https://download.virtualbox.org/virtualbox/debian $(lsb_release -cs) contrib" | \
    sudo tee /etc/apt/sources.list.d/virtualbox.list

# 4. Instalar VirtualBox
sudo apt update
sudo apt install -y virtualbox-7.0

# 5. Agregar usuario al grupo vboxusers
sudo usermod -aG vboxusers $USER

# 6. Reiniciar para aplicar cambios
echo "⚠️ Reinicia el sistema para completar la instalación"
```

### Arch Linux

```bash
# Instalar desde repositorios oficiales
sudo pacman -S virtualbox virtualbox-host-modules-arch

# Cargar módulo del kernel
sudo modprobe vboxdrv

# Agregar al grupo
sudo usermod -aG vboxusers $USER
```

### Fedora/RHEL

```bash
# Agregar repositorio
sudo dnf install -y wget
wget https://download.virtualbox.org/virtualbox/rpm/fedora/virtualbox.repo -O /etc/yum.repos.d/virtualbox.repo

# Instalar dependencias y VirtualBox
sudo dnf install -y kernel-devel kernel-headers
sudo dnf install -y VirtualBox-7.0

# Configurar
sudo /sbin/vboxconfig
sudo usermod -aG vboxusers $USER
```

---

## 🪟 Instalación en Windows

### Paso 1: Descargar

1. Ir a [virtualbox.org/wiki/Downloads](https://www.virtualbox.org/wiki/Downloads)
2. Clic en **"Windows hosts"**
3. Guardar el instalador `.exe`

### Paso 2: Instalar

```
1. Ejecutar el instalador como Administrador
2. Clic en "Next" para las opciones por defecto
3. Advertencia de red: Clic en "Yes" (se desconectará brevemente)
4. Clic en "Install"
5. Permitir la instalación de drivers de Oracle
6. Clic en "Finish"
```

### Paso 3: Verificar Hyper-V

⚠️ **IMPORTANTE:** VirtualBox puede tener conflictos con Hyper-V

```powershell
# Verificar si Hyper-V está activo (PowerShell como Admin)
Get-WindowsOptionalFeature -Online -FeatureName Microsoft-Hyper-V

# Si está habilitado, deshabilitarlo:
Disable-WindowsOptionalFeature -Online -FeatureName Microsoft-Hyper-V-All
```

---

## 🍎 Instalación en macOS

### Con Homebrew (Recomendado)

```bash
# Instalar Homebrew si no lo tienes
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

# Instalar VirtualBox
brew install --cask virtualbox

# En Mac con Apple Silicon (M1/M2/M3):
# VirtualBox tiene soporte limitado, considera UTM o VMware Fusion
```

### Descarga Manual

1. Ir a [virtualbox.org/wiki/Downloads](https://www.virtualbox.org/wiki/Downloads)
2. Clic en **"macOS / Intel hosts"**
3. Abrir el `.dmg` e instalar
4. Permitir extensiones en **Preferencias del Sistema > Seguridad**

---

## 🔧 Extension Pack (Opcional pero Recomendado)

El Extension Pack añade funcionalidades útiles:

- USB 2.0/3.0
- VirtualBox RDP
- Cifrado de disco
- NVMe boot

### Instalación

```bash
# 1. Descargar desde la misma página de VirtualBox
# 2. En VirtualBox: Archivo > Herramientas > Extension Pack Manager
# 3. Clic en "Instalar" y seleccionar el archivo .vbox-extpack
# 4. Aceptar la licencia
```

---

## ✅ Verificación de la Instalación

### 1. Abrir VirtualBox

```bash
# Linux
virtualbox &

# O desde el menú de aplicaciones
```

### 2. Verificar Versión

```
Menú: Ayuda > Acerca de VirtualBox
```

Deberías ver algo como:

```
VirtualBox Versión 7.0.x
```

### 3. Crear una VM de Prueba

1. Clic en **"Nueva"**
2. Nombre: `Test-VM`
3. Tipo: `Linux`
4. Versión: `Ubuntu (64-bit)`
5. Si aparece solo 32-bit, la virtualización no está habilitada

---

## 🔍 Solución de Problemas

### Problema: Solo aparecen opciones de 32-bit

```
Causa: Virtualización no habilitada en BIOS
Solución: Reiniciar > Entrar a BIOS > Habilitar VT-x/AMD-V
```

### Problema: Error "vboxdrv kernel module is not loaded"

```bash
# Linux - Recompilar módulos
sudo /sbin/vboxconfig

# Si falla, instalar headers del kernel
sudo apt install linux-headers-$(uname -r)
sudo /sbin/vboxconfig
```

### Problema: Conflicto con Hyper-V (Windows)

```powershell
# Opción 1: Deshabilitar Hyper-V completamente
bcdedit /set hypervisorlaunchtype off
# Reiniciar

# Opción 2: Usar VirtualBox con Hyper-V (rendimiento reducido)
# VirtualBox 6.0+ soporta esto pero es más lento
```

### Problema: Permisos en Linux

```bash
# Verificar que estás en el grupo vboxusers
groups $USER

# Si no aparece vboxusers:
sudo usermod -aG vboxusers $USER
# Cerrar sesión y volver a entrar
```

---

## 📸 Capturas de Referencia

### Pantalla Principal de VirtualBox

```
┌─────────────────────────────────────────────────────────────────┐
│  Archivo  Máquina  Vista  Entrada  Dispositivos  Ayuda         │
├─────────────────────────────────────────────────────────────────┤
│                                                                 │
│  ┌──────────┐   Bienvenido a VirtualBox                        │
│  │  Nueva   │                                                   │
│  ├──────────┤   VirtualBox es un software de virtualización    │
│  │  Añadir  │   de propósito general...                        │
│  ├──────────┤                                                   │
│  │Configurar│                                                   │
│  ├──────────┤                                                   │
│  │ Iniciar  │                                                   │
│  └──────────┘                                                   │
│                                                                 │
└─────────────────────────────────────────────────────────────────┘
```

---

## 🎯 Checklist de Completado

- [ ] VirtualBox instalado correctamente
- [ ] Extension Pack instalado (opcional)
- [ ] Usuario agregado al grupo `vboxusers` (Linux)
- [ ] Virtualización habilitada en BIOS
- [ ] Opciones de 64-bit disponibles
- [ ] VM de prueba creada exitosamente

---

## ⏭️ Siguiente Paso

Una vez completado, continúa con:
**[02-instalar-kali-linux.md](02-instalar-kali-linux.md)** - Instalación de Kali Linux

---

<p align="center">
  <a href="../1-teoria/04-metodologias-pentest.md">← Teoría</a> |
  <a href="02-instalar-kali-linux.md">Siguiente: Instalar Kali →</a>
</p>
