# 🔢 Direccionamiento IP y Subnetting

<p align="center">
  <img src="../0-assets/05-direccionamiento-ip.svg" alt="Direccionamiento IP" width="100%">
</p>

## Introducción

Entender el **direccionamiento IP** es fundamental para el reconocimiento de redes y la identificación de objetivos durante un pentest.

> **WHY:** Las IPs identifican cada dispositivo en la red; sin entenderlas, no puedes mapear el objetivo.  
> **WHAT FOR:** Calcular rangos de red, identificar subredes, planificar escaneos.  
> **IMPACT:** Eficiencia en reconocimiento y comprensión de la topología de red.

---

## 📍 Direcciones IPv4

### Estructura

Una dirección IPv4 es un número de **32 bits** representado en **4 octetos** separados por puntos.

```
┌─────────────────────────────────────────────────────────────────┐
│  DIRECCIÓN IPv4                                                 │
├─────────────────────────────────────────────────────────────────┤
│                                                                 │
│    192    .    168    .     1     .    100                      │
│  ────────   ────────   ────────   ────────                      │
│   8 bits     8 bits     8 bits     8 bits                       │
│                                                                 │
│  Binario: 11000000.10101000.00000001.01100100                   │
│                                                                 │
│  Total: 32 bits = ~4.3 mil millones de direcciones              │
│                                                                 │
└─────────────────────────────────────────────────────────────────┘
```

### Conversión Decimal ↔ Binario

| Decimal | Binario  |
| ------- | -------- |
| 0       | 00000000 |
| 1       | 00000001 |
| 128     | 10000000 |
| 192     | 11000000 |
| 224     | 11100000 |
| 240     | 11110000 |
| 248     | 11111000 |
| 252     | 11111100 |
| 254     | 11111110 |
| 255     | 11111111 |

**Tabla de potencias de 2:**

```
Posición:  7    6    5    4    3    2    1    0
Valor:    128  64   32   16   8    4    2    1
```

**Ejemplo:** 192 = 128 + 64 = **11**000000

---

## 🏠 Clases de Direcciones IP

```
┌─────────────────────────────────────────────────────────────────┐
│  CLASES DE IP (Obsoletas pero útiles conceptualmente)           │
├───────┬───────────────────────┬─────────────────┬───────────────┤
│ Clase │ Rango                 │ Máscara default │ Uso           │
├───────┼───────────────────────┼─────────────────┼───────────────┤
│   A   │ 1.0.0.0 - 126.x.x.x   │ 255.0.0.0 (/8)  │ Grandes corps │
│   B   │ 128.0.0.0 - 191.x.x.x │ 255.255.0.0(/16)│ Medianas      │
│   C   │ 192.0.0.0 - 223.x.x.x │ 255.255.255.0   │ Pequeñas      │
│   D   │ 224.0.0.0 - 239.x.x.x │ N/A             │ Multicast     │
│   E   │ 240.0.0.0 - 255.x.x.x │ N/A             │ Experimental  │
└───────┴───────────────────────┴─────────────────┴───────────────┘
```

---

## 🔒 Direcciones IP Privadas

Rangos reservados para uso interno (RFC 1918). **No se enrutan en Internet.**

```
┌─────────────────────────────────────────────────────────────────┐
│  RANGOS PRIVADOS                                                │
├───────────────────────────┬─────────────────────────────────────┤
│  Clase A:                 │  10.0.0.0 - 10.255.255.255          │
│                           │  10.0.0.0/8 (16 millones de hosts)  │
├───────────────────────────┼─────────────────────────────────────┤
│  Clase B:                 │  172.16.0.0 - 172.31.255.255        │
│                           │  172.16.0.0/12 (1 millón de hosts)  │
├───────────────────────────┼─────────────────────────────────────┤
│  Clase C:                 │  192.168.0.0 - 192.168.255.255      │
│                           │  192.168.0.0/16 (65,536 hosts)      │
└───────────────────────────┴─────────────────────────────────────┘
```

### Otras Direcciones Especiales

| Rango           | Uso                               |
| --------------- | --------------------------------- |
| 127.0.0.0/8     | Loopback (localhost)              |
| 169.254.0.0/16  | Link-local (APIPA)                |
| 0.0.0.0         | Ruta por defecto / "cualquier IP" |
| 255.255.255.255 | Broadcast limitado                |

---

## 🎭 Máscara de Subred

La máscara define qué parte de la IP es **red** y qué parte es **host**.

```
┌─────────────────────────────────────────────────────────────────┐
│  EJEMPLO: 192.168.1.100 con máscara 255.255.255.0               │
├─────────────────────────────────────────────────────────────────┤
│                                                                 │
│  IP:      192.168.1.100                                         │
│           ├────────────┤ ├────┤                                 │
│            Parte de Red   Host                                  │
│                                                                 │
│  Máscara: 255.255.255.0                                         │
│           ├────────────┤ ├────┤                                 │
│           11111111.11111111.11111111.00000000                   │
│                                                                 │
│  Red:     192.168.1.0                                           │
│  Hosts:   192.168.1.1 - 192.168.1.254                           │
│  Broadcast: 192.168.1.255                                       │
│                                                                 │
└─────────────────────────────────────────────────────────────────┘
```

### Notación CIDR

| Máscara         | CIDR | Hosts disponibles |
| --------------- | ---- | ----------------- |
| 255.0.0.0       | /8   | 16,777,214        |
| 255.255.0.0     | /16  | 65,534            |
| 255.255.255.0   | /24  | 254               |
| 255.255.255.128 | /25  | 126               |
| 255.255.255.192 | /26  | 62                |
| 255.255.255.224 | /27  | 30                |
| 255.255.255.240 | /28  | 14                |
| 255.255.255.248 | /29  | 6                 |
| 255.255.255.252 | /30  | 2                 |

**Fórmula de hosts:** `2^(32-CIDR) - 2`

---

## 🧮 Subnetting: Calcular Subredes

### Ejemplo Práctico

**Problema:** Dividir 192.168.1.0/24 en 4 subredes

```
Red original: 192.168.1.0/24 (254 hosts)
Subredes necesarias: 4
Bits prestados: 2 (2² = 4)
Nueva máscara: /26 (255.255.255.192)
```

**Resultado:**

| Subred           | Rango       | Broadcast | Hosts |
| ---------------- | ----------- | --------- | ----- |
| 192.168.1.0/26   | .1 - .62    | .63       | 62    |
| 192.168.1.64/26  | .65 - .126  | .127      | 62    |
| 192.168.1.128/26 | .129 - .190 | .191      | 62    |
| 192.168.1.192/26 | .193 - .254 | .255      | 62    |

### Método Rápido

Para /26, el incremento es 256 - 192 = **64**

```
Subred 1: 192.168.1.0   (0)
Subred 2: 192.168.1.64  (0 + 64)
Subred 3: 192.168.1.128 (64 + 64)
Subred 4: 192.168.1.192 (128 + 64)
```

---

## 🌐 NAT (Network Address Translation)

```
┌─────────────────────────────────────────────────────────────────┐
│                            NAT                                  │
├─────────────────────────────────────────────────────────────────┤
│                                                                 │
│  RED PRIVADA                     │           INTERNET           │
│                                  │                              │
│  ┌─────────┐                     │                              │
│  │ PC1     │                     │                              │
│  │ 192.168.│                     │                              │
│  │ 1.10    │──┐                  │                              │
│  └─────────┘  │   ┌─────────┐    │    ┌──────────────┐          │
│               ├──►│ Router  │────┼───►│  Servidor    │          │
│  ┌─────────┐  │   │ NAT     │    │    │  Público     │          │
│  │ PC2     │──┤   │         │    │    │  8.8.8.8     │          │
│  │ 192.168.│  │   │ IP Púb: │    │    └──────────────┘          │
│  │ 1.20    │──┘   │203.0.113│    │                              │
│  └─────────┘      └─────────┘    │                              │
│                                  │                              │
└─────────────────────────────────────────────────────────────────┘

El router traduce IPs privadas a la IP pública
Permite que múltiples dispositivos compartan una IP pública
```

**Tipos de NAT:**

| Tipo     | Descripción                                               |
| -------- | --------------------------------------------------------- |
| **SNAT** | Source NAT - Cambia IP origen                             |
| **DNAT** | Destination NAT - Cambia IP destino                       |
| **PAT**  | Port Address Translation - Múltiples IPs → 1 IP + puertos |

---

## 📡 IPv6 (Breve Introducción)

```
┌─────────────────────────────────────────────────────────────────┐
│  IPv6                                                           │
├─────────────────────────────────────────────────────────────────┤
│  • 128 bits (vs 32 bits de IPv4)                                │
│  • 340 undecillones de direcciones                              │
│  • Formato: 2001:0db8:85a3:0000:0000:8a2e:0370:7334              │
│  • Se pueden omitir ceros: 2001:db8:85a3::8a2e:370:7334         │
│  • Loopback: ::1                                                │
│  • Link-local: fe80::/10                                        │
└─────────────────────────────────────────────────────────────────┘
```

---

## 🔧 Comandos Útiles

### Ver configuración de red

```bash
# WHY: Identificar IPs, máscaras y gateways de la máquina
# WHAT FOR: Entender la posición del atacante/objetivo en la red
# IMPACT: Información base para cualquier ataque de red

# Linux
ip addr show
ip route show

# Ver IP y máscara
ip -4 addr show eth0 | grep inet

# Ver gateway
ip route | grep default
```

### Calcular información de subred

```bash
# Usando ipcalc
ipcalc 192.168.1.0/24

# Usando sipcalc
sipcalc 192.168.1.100/26

# Instalar si no está
sudo apt install ipcalc sipcalc
```

### Ejemplo de salida ipcalc

```
$ ipcalc 192.168.1.100/26

Address:   192.168.1.100        11000000.10101000.00000001.01 100100
Netmask:   255.255.255.192 = 26 11111111.11111111.11111111.11 000000
Wildcard:  0.0.0.63             00000000.00000000.00000000.00 111111
=>
Network:   192.168.1.64/26      11000000.10101000.00000001.01 000000
HostMin:   192.168.1.65         11000000.10101000.00000001.01 000001
HostMax:   192.168.1.126        11000000.10101000.00000001.01 111110
Broadcast: 192.168.1.127        11000000.10101000.00000001.01 111111
Hosts/Net: 62                    Class C, Private Internet
```

---

## 🎯 Relevancia para Pentesting

```
┌─────────────────────────────────────────────────────────────────┐
│  ¿CÓMO USAMOS ESTO EN HACKING?                                  │
├─────────────────────────────────────────────────────────────────┤
│                                                                 │
│  1. RECONOCIMIENTO                                              │
│     • Calcular rango de IPs a escanear                          │
│     • Identificar límites de la red objetivo                    │
│                                                                 │
│  2. ESCANEO                                                     │
│     • nmap 192.168.1.0/24 (escanear toda la subred)             │
│     • Identificar hosts vivos                                   │
│                                                                 │
│  3. EVASIÓN                                                     │
│     • Entender si hay NAT (dificulta tracking)                  │
│     • IP spoofing con conocimiento de rangos válidos            │
│                                                                 │
│  4. POST-EXPLOTACIÓN                                            │
│     • Identificar otras subredes para pivoting                  │
│     • Mapear la red interna desde un host comprometido          │
│                                                                 │
└─────────────────────────────────────────────────────────────────┘
```

---

## 🎓 Ejercicios Prácticos

### Ejercicio 1: Identificar información de red

Dada la IP 10.20.30.40/22, calcula:

- Dirección de red
- Rango de hosts
- Broadcast
- Cantidad de hosts disponibles

### Ejercicio 2: Subnetting

Divide 172.16.0.0/16 en 8 subredes iguales

### Ejercicio 3: Identificar tipo de IP

Clasifica estas IPs (pública/privada):

- 192.168.1.1
- 8.8.8.8
- 172.20.0.1
- 10.0.0.1
- 203.0.113.50

---

## 📚 Referencias

- RFC 791 - Internet Protocol
- RFC 1918 - Private Address Space
- RFC 4632 - CIDR
- Cisco CCNA Study Materials

---

<p align="center">
  <a href="03-protocolos-esenciales.md">← Anterior</a> |
  <a href="../2-ejercicios/01-comandos-red.md">Siguiente: Ejercicios →</a>
</p>
