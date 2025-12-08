# 🌐 Ejercicio 03: Configurar Red en VirtualBox

## Objetivo

Configurar diferentes modos de red en VirtualBox para crear un laboratorio seguro y funcional.

> **WHY:** La configuración de red correcta es esencial para practicar hacking.  
> **WHAT FOR:** Aislar nuestras prácticas y simular diferentes escenarios.  
> **IMPACT:** Laboratorio seguro sin riesgo de afectar redes reales.

---

## 🔌 Modos de Red en VirtualBox

VirtualBox ofrece varios modos de red, cada uno con un propósito específico:

```
┌─────────────────────────────────────────────────────────────────┐
│                    MODOS DE RED                                 │
├─────────────┬───────────────────────────────────────────────────┤
│ NAT         │ Acceso a internet, aislado de la red local        │
│ Bridge      │ Conectado directamente a la red física            │
│ Host-Only   │ Solo comunicación con el host                     │
│ Internal    │ Solo comunicación entre VMs                       │
│ NAT Network │ NAT compartido entre varias VMs                   │
└─────────────┴───────────────────────────────────────────────────┘
```

---

## 📊 Comparativa de Modos

| Modo            | Internet | Host→VM | VM→Host | VM↔VM | Uso Principal       |
| --------------- | -------- | ------- | ------- | ----- | ------------------- |
| **NAT**         | ✅       | ❌      | ✅      | ❌    | Navegación simple   |
| **Bridged**     | ✅       | ✅      | ✅      | ✅    | Red real            |
| **Host-Only**   | ❌       | ✅      | ✅      | ✅    | Laboratorio aislado |
| **Internal**    | ❌       | ❌      | ❌      | ✅    | Lab 100% aislado    |
| **NAT Network** | ✅       | ❌      | ✅      | ✅    | Lab con internet    |

---

## 🛡️ Configuración Recomendada para el Bootcamp

Para nuestro laboratorio usaremos **dos adaptadores**:

```
┌─────────────────────────────────────────────────────────────────┐
│                CONFIGURACIÓN DE RED KALI                        │
├─────────────────────────────────────────────────────────────────┤
│                                                                 │
│  Adaptador 1: NAT                                               │
│  └── Para acceso a internet (actualizaciones, descargas)        │
│                                                                 │
│  Adaptador 2: Host-Only                                         │
│  └── Para comunicación con otras VMs y el host                  │
│                                                                 │
└─────────────────────────────────────────────────────────────────┘
```

---

## 🔧 Paso 1: Crear Red Host-Only

### En VirtualBox (Global)

```
1. Archivo > Herramientas > Network Manager
   (O Archivo > Administrador de red del host)

2. Pestaña "Host-only Networks"

3. Clic en "Crear" (icono +)

4. Configurar la red:
   ┌─ Adaptador ──────────────────────────┐
   │  IPv4: 192.168.56.1                  │
   │  Máscara: 255.255.255.0              │
   │  IPv6: (dejar vacío)                 │
   └──────────────────────────────────────┘

   ┌─ Servidor DHCP ──────────────────────┐
   │  Habilitar: ✅                        │
   │  IP servidor: 192.168.56.100         │
   │  Máscara: 255.255.255.0              │
   │  Límite inferior: 192.168.56.101     │
   │  Límite superior: 192.168.56.254     │
   └──────────────────────────────────────┘

5. Clic en "Aplicar"
```

---

## 🔧 Paso 2: Configurar Adaptadores en Kali

### Acceder a Configuración

```
1. Seleccionar VM de Kali (apagada)
2. Clic derecho > Configuración
3. Ir a "Red"
```

### Adaptador 1: NAT

```
┌─ Adaptador 1 ───────────────────────────────────────────────────┐
│  ✅ Habilitar adaptador de red                                  │
│                                                                 │
│  Conectado a: NAT                                               │
│                                                                 │
│  Avanzadas:                                                     │
│    Tipo de adaptador: Intel PRO/1000 MT Desktop                 │
│    Modo promiscuo: Denegar                                      │
│    Dirección MAC: (auto-generada)                               │
└─────────────────────────────────────────────────────────────────┘
```

### Adaptador 2: Host-Only

```
┌─ Adaptador 2 ───────────────────────────────────────────────────┐
│  ✅ Habilitar adaptador de red                                  │
│                                                                 │
│  Conectado a: Adaptador solo-anfitrión                          │
│  Nombre: vboxnet0 (o el que creaste)                            │
│                                                                 │
│  Avanzadas:                                                     │
│    Tipo de adaptador: Intel PRO/1000 MT Desktop                 │
│    Modo promiscuo: Permitir todo                                │
│    Dirección MAC: (auto-generada)                               │
└─────────────────────────────────────────────────────────────────┘
```

---

## 🔧 Paso 3: Verificar en Kali

### Iniciar Kali y Abrir Terminal

```bash
# Ver interfaces de red
ip addr

# Deberías ver algo como:
# eth0 - NAT (IP tipo 10.0.2.x)
# eth1 - Host-Only (IP tipo 192.168.56.x)
```

### Verificar Conectividad

```bash
# WHY: Confirmar que ambas redes funcionan correctamente
# WHAT FOR: Asegurar acceso a internet y comunicación con host
# IMPACT: Lab funcional para todas las prácticas

# Test internet (a través de NAT)
ping -c 4 8.8.8.8
ping -c 4 google.com

# Test conexión al host (a través de Host-Only)
ping -c 4 192.168.56.1

# Ver rutas
ip route
```

### Salida Esperada

```
$ ip addr
1: lo: <LOOPBACK,UP,LOWER_UP> ...
    inet 127.0.0.1/8 scope host lo

2: eth0: <BROADCAST,MULTICAST,UP,LOWER_UP> ...
    inet 10.0.2.15/24 brd 10.0.2.255 scope global dynamic eth0

3: eth1: <BROADCAST,MULTICAST,UP,LOWER_UP> ...
    inet 192.168.56.101/24 brd 192.168.56.255 scope global dynamic eth1
```

---

## 📡 Modo Promiscuo (Importante para Sniffing)

Para capturar tráfico de red con Wireshark, necesitas modo promiscuo:

```
Configuración VM > Red > Adaptador > Avanzadas:
  Modo promiscuo: Permitir todo
```

| Opción        | Descripción                               |
| ------------- | ----------------------------------------- |
| Denegar       | Solo tráfico para esta VM                 |
| Permitir VMs  | Tráfico entre VMs de la misma red         |
| Permitir todo | Todo el tráfico (necesario para sniffing) |

---

## 🖥️ Configurar IP Estática (Opcional)

Si prefieres IP fija en lugar de DHCP:

### Método 1: NetworkManager GUI

```
1. Clic en icono de red (esquina superior derecha)
2. Configuración de red cableada
3. Engranaje en la conexión eth1
4. IPv4:
   - Método: Manual
   - Dirección: 192.168.56.10
   - Máscara: 255.255.255.0
   - Gateway: (vacío para Host-Only)
5. Aplicar
```

### Método 2: Archivo de Configuración

```bash
# Editar configuración de interfaces
sudo nano /etc/network/interfaces

# Agregar:
auto eth1
iface eth1 inet static
    address 192.168.56.10
    netmask 255.255.255.0

# Reiniciar networking
sudo systemctl restart networking
```

---

## 🔬 Crear Red de Laboratorio Completa

Para un lab con múltiples VMs (víctimas y atacantes):

### Diagrama de Red del Lab

```
                    ┌─────────────────┐
                    │    INTERNET     │
                    └────────┬────────┘
                             │
                    ┌────────┴────────┐
                    │   NAT (eth0)    │
                    └────────┬────────┘
                             │
    ┌────────────────────────┼────────────────────────┐
    │                        │                        │
    │    ┌───────────────────┴───────────────────┐    │
    │    │         Host-Only Network             │    │
    │    │           192.168.56.0/24             │    │
    │    └───────────────────┬───────────────────┘    │
    │                        │                        │
    │    ┌──────────┬────────┴────────┬──────────┐    │
    │    │          │                 │          │    │
    │  ┌─┴─┐      ┌─┴─┐             ┌─┴─┐      ┌─┴─┐  │
    │  │HOST│     │Kali│            │Win│      │Meta│ │
    │  │.1  │     │.10 │            │.20│      │.30 │ │
    │  └───┘      └───┘             └───┘      └───┘  │
    │                                                 │
    │  Host     Atacante          Víctima   Víctima  │
    │  (tu PC)  (tu Kali)         (Windows) (Metaspl)│
    │                                                 │
    └─────────────────────────────────────────────────┘
```

### IPs del Laboratorio

| Máquina        | IP            | Rol             |
| -------------- | ------------- | --------------- |
| Host (tu PC)   | 192.168.56.1  | Administración  |
| Kali Linux     | 192.168.56.10 | Atacante        |
| Windows VM     | 192.168.56.20 | Víctima Windows |
| Metasploitable | 192.168.56.30 | Víctima Linux   |

---

## 🎯 Ejercicio: Escanear la Red

Una vez configurado, prueba tu primer escaneo:

```bash
# WHY: Verificar que la configuración de red funciona
# WHAT FOR: Practicar el primer uso de nmap
# IMPACT: Confirmar que el lab está listo

# Escaneo básico de la red Host-Only
nmap -sn 192.168.56.0/24

# Deberías ver al menos:
# 192.168.56.1 (tu host)
# 192.168.56.10x (tu Kali)
```

---

## 🔍 Solución de Problemas

### Problema: eth1 no obtiene IP

```bash
# Reiniciar DHCP
sudo dhclient eth1

# O reiniciar NetworkManager
sudo systemctl restart NetworkManager
```

### Problema: No hay conexión al host

```bash
# Verificar que la red Host-Only existe
# En VirtualBox: Archivo > Herramientas > Network Manager

# Verificar firewall del host
# Windows: Permitir VirtualBox a través del firewall
# Linux: sudo iptables -L
```

### Problema: Sin internet en Kali

```bash
# Verificar que eth0 (NAT) está activo
ip addr show eth0

# Verificar DNS
cat /etc/resolv.conf

# Si no hay DNS, agregar:
echo "nameserver 8.8.8.8" | sudo tee /etc/resolv.conf
```

---

## 🎯 Checklist de Completado

- [ ] Red Host-Only creada en VirtualBox
- [ ] Adaptador 1 (NAT) configurado
- [ ] Adaptador 2 (Host-Only) configurado
- [ ] Kali obtiene IP en ambas interfaces
- [ ] Ping a internet funciona (8.8.8.8)
- [ ] Ping al host funciona (192.168.56.1)
- [ ] Modo promiscuo habilitado en Adaptador 2

---

## ⏭️ Siguiente Paso

Una vez completado, continúa con:
**[04-primeros-comandos.md](04-primeros-comandos.md)** - Primeros comandos en Kali

---

<p align="center">
  <a href="02-instalar-kali-linux.md">← Anterior</a> |
  <a href="04-primeros-comandos.md">Siguiente: Primeros Comandos →</a>
</p>
