# 🔬 Proyecto Semana 01: Configurar Laboratorio Completo

<p align="center">
  <img src="../0-assets/06-arquitectura-laboratorio.svg" alt="Arquitectura del Laboratorio" width="100%">
</p>

<!-- uso-ia:inicio -->
> [!IMPORTANT]
> **Declara el uso de IA.** Tu entrega incluye un archivo `USO-IA.md`, también si no usaste IA. Sin él
> no se evalúa. Copia la [plantilla](../../../docs/plantillas/USO-IA.md) y lee la [política de uso de IA](../../../docs/uso-de-ia.md).
<!-- uso-ia:fin -->

## Objetivo del Proyecto

Configurar un laboratorio de hacking ético completo y funcional que usarás durante todo el bootcamp.

> **WHY:** Un lab bien configurado es esencial para practicar de forma segura.  
> **WHAT FOR:** Tener un entorno controlado para todas las semanas del bootcamp.  
> **IMPACT:** Base sólida para aprender técnicas de hacking sin riesgos legales.

---

## 📋 Entregables del Proyecto

Al finalizar, deberás tener:

1. ✅ VirtualBox instalado y configurado
2. ✅ Kali Linux funcionando y actualizado
3. ✅ Red Host-Only configurada
4. ✅ Metasploitable 2 instalado (máquina víctima)
5. ✅ Conectividad entre VMs verificada
6. ✅ Snapshot de cada VM en estado limpio
7. ✅ Documentación de tu laboratorio

---

## 🏗️ Arquitectura del Laboratorio

```
┌─────────────────────────────────────────────────────────────────────┐
│                        TU COMPUTADORA (HOST)                        │
│                         192.168.56.1                                │
├─────────────────────────────────────────────────────────────────────┤
│                                                                     │
│  ┌─────────────────────────────────────────────────────────────┐   │
│  │              RED HOST-ONLY: 192.168.56.0/24                 │   │
│  │                                                             │   │
│  │   ┌─────────────┐              ┌─────────────────────┐      │   │
│  │   │             │              │                     │      │   │
│  │   │ KALI LINUX  │◄────────────►│  METASPLOITABLE 2   │      │   │
│  │   │ (Atacante)  │              │     (Víctima)       │      │   │
│  │   │             │              │                     │      │   │
│  │   │ 192.168.56.10              │  192.168.56.20      │      │   │
│  │   │             │              │                     │      │   │
│  │   └──────┬──────┘              └─────────────────────┘      │   │
│  │          │                                                   │   │
│  └──────────┼───────────────────────────────────────────────────┘   │
│             │                                                       │
│  ┌──────────┴───────────┐                                          │
│  │      RED NAT         │                                          │
│  │   (Acceso Internet)  │                                          │
│  │      10.0.2.0/24     │                                          │
│  └──────────────────────┘                                          │
│                                                                     │
└─────────────────────────────────────────────────────────────────────┘
```

---

## 📝 Paso 1: Verificar Kali Linux

Si completaste los ejercicios anteriores, ya deberías tener Kali configurado.

### Checklist de Kali

```bash
# Abrir terminal en Kali y verificar:

# 1. Sistema actualizado
sudo apt update && sudo apt upgrade -y

# 2. Verificar interfaces de red
ip addr
# Debe mostrar eth0 (NAT) y eth1 (Host-Only)

# 3. Verificar conectividad
ping -c 2 8.8.8.8          # Internet
ping -c 2 192.168.56.1     # Host

# 4. Verificar herramientas básicas
nmap --version
msfconsole -v
```

---

## 📝 Paso 2: Instalar Metasploitable 2

Metasploitable es una VM intencionalmente vulnerable para practicar.

### Descargar Metasploitable 2

```
1. Ir a: https://sourceforge.net/projects/metasploitable/
2. Descargar "Metasploitable2-Linux.zip"
3. Descomprimir el archivo
4. Encontrarás un archivo .vmdk (disco virtual)
```

### Crear VM para Metasploitable

```
En VirtualBox:

1. Clic en "Nueva"

2. Configurar nombre y tipo:
   - Nombre: Metasploitable2
   - Carpeta: (por defecto)
   - Tipo: Linux
   - Versión: Ubuntu (64-bit)

3. Memoria RAM: 1024 MB (1 GB es suficiente)

4. Disco duro:
   - Seleccionar "Usar un archivo de disco duro virtual existente"
   - Clic en el icono de carpeta
   - Clic en "Añadir"
   - Seleccionar el archivo .vmdk descargado

5. Clic en "Crear"
```

### Configurar Red de Metasploitable

```
Configuración > Red:

Adaptador 1:
  ✅ Habilitar adaptador de red
  Conectado a: Adaptador solo-anfitrión
  Nombre: vboxnet0

⚠️ IMPORTANTE: NO conectar a NAT ni Bridged
   Metasploitable es MUY vulnerable y no debe tener acceso a internet
```

### Iniciar Metasploitable

```
Credenciales por defecto:
  Usuario: msfadmin
  Password: msfadmin

Al iniciar verás:
  metasploitable login: msfadmin
  Password: msfadmin

  msfadmin@metasploitable:~$
```

### Verificar IP de Metasploitable

```bash
# En Metasploitable
ifconfig
# Buscar eth0 con IP 192.168.56.x

# Si no tiene IP:
sudo dhclient eth0
ifconfig
```

---

## 📝 Paso 3: Verificar Conectividad

### Desde Kali hacia Metasploitable

```bash
# En Kali, verificar conexión a Metasploitable
ping -c 4 192.168.56.20    # Ajustar IP según tu Metasploitable

# Si funciona:
# PING 192.168.56.20: 64 bytes from 192.168.56.20: icmp_seq=1 ttl=64
```

### Primer Escaneo de Prueba

```bash
# WHY: Verificar que podemos escanear la máquina víctima
# WHAT FOR: Confirmar que el lab está listo para practicar
# IMPACT: Validación completa del entorno

# Desde Kali, escanear Metasploitable
nmap -sV 192.168.56.20

# Deberías ver muchos puertos abiertos:
# 21/tcp   open  ftp         vsftpd 2.3.4
# 22/tcp   open  ssh         OpenSSH 4.7p1
# 23/tcp   open  telnet      Linux telnetd
# 25/tcp   open  smtp        Postfix smtpd
# 80/tcp   open  http        Apache httpd 2.2.8
# ...
```

---

## 📝 Paso 4: Crear Snapshots

### ¿Qué es un Snapshot?

Un snapshot es una "foto" del estado actual de la VM. Permite volver a ese estado si algo sale mal.

### Crear Snapshot de Kali

```
1. Seleccionar VM de Kali (apagada o encendida)
2. Máquina > Tomar instantánea (o Ctrl+Shift+S)
3. Nombre: "Kali - Instalación Limpia"
4. Descripción: "Kali actualizado, red configurada, listo para lab"
5. Clic en "Aceptar"
```

### Crear Snapshot de Metasploitable

```
1. Seleccionar VM Metasploitable
2. Máquina > Tomar instantánea
3. Nombre: "Metasploitable - Estado Original"
4. Descripción: "Sin modificaciones, listo para prácticas"
5. Clic en "Aceptar"
```

### Restaurar un Snapshot

```
Si algo sale mal:
1. Apagar la VM
2. Clic derecho > Instantáneas
3. Seleccionar el snapshot deseado
4. Clic en "Restaurar"
```

---

## 📝 Paso 5: Documentar tu Laboratorio

Crea un archivo de documentación de tu lab:

```bash
# En Kali, crear documento
nano ~/bootcamp-lab/mi-laboratorio.md
```

### Plantilla de Documentación

```markdown
# Mi Laboratorio de Hacking Ético

## Fecha de Configuración

[Fecha actual]

## Máquinas Virtuales

### Kali Linux (Atacante)

- **Versión:** [Ej: 2026.3]
- **RAM:** [Ej: 4 GB]
- **CPUs:** [Ej: 2]
- **IP NAT:** [Ej: 10.0.2.15]
- **IP Host-Only:** [Ej: 192.168.56.10]
- **Snapshot:** "Instalación Limpia"

### Metasploitable 2 (Víctima)

- **Versión:** 2.0.0
- **RAM:** 1 GB
- **IP Host-Only:** [Ej: 192.168.56.20]
- **Credenciales:** msfadmin / msfadmin
- **Snapshot:** "Estado Original"

## Configuración de Red

### Red Host-Only

- **Nombre:** vboxnet0
- **Rango:** 192.168.56.0/24
- **DHCP:** Habilitado (192.168.56.101 - 192.168.56.254)

## Notas Adicionales

[Cualquier configuración especial o problemas resueltos]
```

---

## 📝 Paso 6: Verificación Final

### Script de Verificación

Ejecuta este script en Kali para verificar todo:

```bash
#!/bin/bash
#====================================
# Bootcamp Hacking Ético - Semana 01
# Script: Verificación del Laboratorio
#
# WHY: Confirmar que todo el lab está configurado correctamente
# WHAT FOR: Checklist automatizado antes de empezar a practicar
# IMPACT: Detectar problemas de configuración temprano
#
# ⚠️ ADVERTENCIA: Solo para uso educativo
#====================================

echo "=========================================="
echo "  VERIFICACIÓN DEL LABORATORIO"
echo "=========================================="
echo ""

# Verificar interfaces
echo "[1/5] Verificando interfaces de red..."
if ip addr | grep -q "192.168.56"; then
    echo "  ✅ Red Host-Only configurada"
else
    echo "  ❌ Red Host-Only NO encontrada"
fi

if ip addr | grep -q "10.0.2"; then
    echo "  ✅ Red NAT configurada"
else
    echo "  ❌ Red NAT NO encontrada"
fi

# Verificar internet
echo ""
echo "[2/5] Verificando acceso a internet..."
if ping -c 1 8.8.8.8 &> /dev/null; then
    echo "  ✅ Acceso a internet OK"
else
    echo "  ❌ Sin acceso a internet"
fi

# Verificar host
echo ""
echo "[3/5] Verificando conexión al host..."
if ping -c 1 192.168.56.1 &> /dev/null; then
    echo "  ✅ Conexión al host OK"
else
    echo "  ❌ Sin conexión al host"
fi

# Verificar Metasploitable (ajustar IP si es diferente)
echo ""
echo "[4/5] Verificando Metasploitable..."
METASPLOITABLE_IP="192.168.56.20"
if ping -c 1 $METASPLOITABLE_IP &> /dev/null; then
    echo "  ✅ Metasploitable accesible en $METASPLOITABLE_IP"
else
    echo "  ⚠️  Metasploitable no responde en $METASPLOITABLE_IP"
    echo "     (Asegúrate de que esté encendida)"
fi

# Verificar herramientas
echo ""
echo "[5/5] Verificando herramientas..."
tools=("nmap" "msfconsole" "burpsuite" "sqlmap" "hydra")
for tool in "${tools[@]}"; do
    if command -v $tool &> /dev/null; then
        echo "  ✅ $tool instalado"
    else
        echo "  ❌ $tool NO encontrado"
    fi
done

echo ""
echo "=========================================="
echo "  VERIFICACIÓN COMPLETADA"
echo "=========================================="
```

### Ejecutar Verificación

```bash
# Guardar como verificar-lab.sh
nano ~/bootcamp-lab/verificar-lab.sh
# Pegar el script

# Dar permisos y ejecutar
chmod +x ~/bootcamp-lab/verificar-lab.sh
./~/bootcamp-lab/verificar-lab.sh
```

---

## 🎯 Checklist Final del Proyecto

### Infraestructura

- [ ] VirtualBox instalado
- [ ] Kali Linux funcionando
- [ ] Metasploitable 2 funcionando
- [ ] Red Host-Only creada y funcionando

### Conectividad

- [ ] Kali tiene acceso a internet (NAT)
- [ ] Kali puede hacer ping al host (192.168.56.1)
- [ ] Kali puede hacer ping a Metasploitable
- [ ] nmap escanea correctamente Metasploitable

### Seguridad

- [ ] Metasploitable NO tiene acceso a internet
- [ ] Passwords por defecto cambiados en Kali
- [ ] Claves SSH regeneradas en Kali

### Documentación

- [ ] Snapshots creados para ambas VMs
- [ ] Documentación del lab completada
- [ ] Script de verificación ejecutado exitosamente

---

## 🏆 ¡Felicidades!

Has completado la configuración de tu laboratorio de hacking ético. Este entorno te servirá para:

- ✅ Semana 05-06: Reconocimiento y OSINT
- ✅ Semana 07: Escaneo con Nmap
- ✅ Semana 08-11: Web Hacking y APIs
- ✅ Semana 12-15: Vulnerabilidades y explotación
- ✅ Semana 16-19: Escalada de privilegios y Active Directory
- ✅ Semana 20: Post-explotación

---

## 🚀 Próximos Pasos

1. **Practica** los comandos aprendidos
2. **Explora** las herramientas de Kali
3. **Prepárate** para la Semana 02: Fundamentos de Redes

---

<p align="center">
  <a href="../2-ejercicios/04-primeros-comandos.md">← Ejercicios</a> |
  <a href="../4-recursos/lecturas-recomendadas.md">Recursos →</a>
</p>
