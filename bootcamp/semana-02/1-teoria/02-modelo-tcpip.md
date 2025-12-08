# 🌍 Modelo TCP/IP

<p align="center">
  <img src="../0-assets/02-osi-vs-tcpip.svg" alt="Comparación OSI vs TCP/IP" width="100%">
</p>

## Introducción

El **modelo TCP/IP** es el modelo de red usado en Internet. A diferencia del OSI (teórico), TCP/IP es un modelo **práctico** que define cómo funciona realmente la red.

> **WHY:** TCP/IP es el modelo real que usamos todos los días en Internet.  
> **WHAT FOR:** Entender cómo fluyen los datos en redes reales.  
> **IMPACT:** Conocimiento aplicable directamente al pentesting.

---

## 📊 Las 4 Capas del Modelo TCP/IP

```
┌─────────────────────────────────────────────────────────────────┐
│                      MODELO TCP/IP                              │
├─────────────────────────────────────────────────────────────────┤
│  4. Aplicación    │  HTTP, FTP, DNS, SSH, SMTP                 │
├───────────────────┼─────────────────────────────────────────────┤
│  3. Transporte    │  TCP, UDP                                  │
├───────────────────┼─────────────────────────────────────────────┤
│  2. Internet      │  IP, ICMP, ARP                             │
├───────────────────┼─────────────────────────────────────────────┤
│  1. Acceso a Red  │  Ethernet, WiFi, PPP                       │
└─────────────────────────────────────────────────────────────────┘
```

---

## 🔄 Comparación OSI vs TCP/IP

```
┌──────────────────────┬──────────────────────┐
│      MODELO OSI      │    MODELO TCP/IP     │
├──────────────────────┼──────────────────────┤
│  7. Aplicación       │                      │
├──────────────────────┤  4. Aplicación       │
│  6. Presentación     │                      │
├──────────────────────┤                      │
│  5. Sesión           │                      │
├──────────────────────┼──────────────────────┤
│  4. Transporte       │  3. Transporte       │
├──────────────────────┼──────────────────────┤
│  3. Red              │  2. Internet         │
├──────────────────────┼──────────────────────┤
│  2. Enlace de Datos  │                      │
├──────────────────────┤  1. Acceso a Red     │
│  1. Física           │                      │
└──────────────────────┴──────────────────────┘
```

| Aspecto          | OSI                | TCP/IP                  |
| ---------------- | ------------------ | ----------------------- |
| **Capas**        | 7                  | 4                       |
| **Tipo**         | Teórico/Referencia | Práctico/Implementación |
| **Desarrollo**   | ISO                | DARPA/DoD               |
| **Uso**          | Educación, diseño  | Internet real           |
| **Flexibilidad** | Rígido             | Flexible                |

---

## 📖 Detalle de Cada Capa TCP/IP

### Capa 4: Aplicación

```
┌─────────────────────────────────────────────────────────────────┐
│  CAPA 4 - APLICACIÓN                                            │
├─────────────────────────────────────────────────────────────────┤
│  Combina las capas 5, 6 y 7 de OSI                              │
│                                                                 │
│  Protocolos:                                                    │
│  • HTTP/HTTPS (80/443) - Web                                    │
│  • FTP (21) - Transferencia de archivos                         │
│  • SSH (22) - Acceso remoto seguro                              │
│  • Telnet (23) - Acceso remoto inseguro                         │
│  • SMTP (25) - Envío de correo                                  │
│  • DNS (53) - Resolución de nombres                             │
│  • DHCP (67/68) - Asignación de IPs                             │
│  • POP3 (110) - Recepción de correo                             │
│  • IMAP (143) - Correo avanzado                                 │
│  • SNMP (161) - Gestión de red                                  │
│  • LDAP (389) - Directorio                                      │
│  • SMB (445) - Compartir archivos Windows                       │
│  • RDP (3389) - Escritorio remoto                               │
└─────────────────────────────────────────────────────────────────┘
```

---

### Capa 3: Transporte

```
┌─────────────────────────────────────────────────────────────────┐
│  CAPA 3 - TRANSPORTE                                            │
├─────────────────────────────────────────────────────────────────┤
│                                                                 │
│  ┌─────────────────────────┐  ┌─────────────────────────┐      │
│  │          TCP            │  │          UDP            │      │
│  ├─────────────────────────┤  ├─────────────────────────┤      │
│  │ ✅ Orientado a conexión │  │ ❌ Sin conexión         │      │
│  │ ✅ Confiable            │  │ ❌ No confiable         │      │
│  │ ✅ Control de flujo     │  │ ❌ Sin control          │      │
│  │ ✅ Ordenado             │  │ ❌ Sin orden            │      │
│  │ ❌ Más lento            │  │ ✅ Más rápido           │      │
│  │ ❌ Más overhead         │  │ ✅ Menos overhead       │      │
│  └─────────────────────────┘  └─────────────────────────┘      │
│                                                                 │
└─────────────────────────────────────────────────────────────────┘
```

#### Three-Way Handshake (TCP)

<p align="center">
  <img src="../0-assets/04-tcp-handshake.svg" alt="TCP Three-Way Handshake" width="100%">
</p>

```
    Cliente                         Servidor
       │                               │
       │  ──────── SYN ───────────►   │  1. Cliente inicia
       │                               │
       │  ◄─────── SYN-ACK ────────   │  2. Servidor responde
       │                               │
       │  ──────── ACK ───────────►   │  3. Cliente confirma
       │                               │
       │      CONEXIÓN ESTABLECIDA     │
       │                               │
```

#### Four-Way Handshake (Cierre TCP)

```
    Cliente                         Servidor
       │                               │
       │  ──────── FIN ───────────►   │  1. Cliente quiere cerrar
       │                               │
       │  ◄─────── ACK ────────────   │  2. Servidor confirma
       │                               │
       │  ◄─────── FIN ────────────   │  3. Servidor cierra
       │                               │
       │  ──────── ACK ───────────►   │  4. Cliente confirma
       │                               │
       │      CONEXIÓN CERRADA         │
       │                               │
```

---

### Capa 2: Internet

```
┌─────────────────────────────────────────────────────────────────┐
│  CAPA 2 - INTERNET                                              │
├─────────────────────────────────────────────────────────────────┤
│                                                                 │
│  Protocolo IP (Internet Protocol):                              │
│  • Direccionamiento lógico (IPv4/IPv6)                          │
│  • Enrutamiento de paquetes                                     │
│  • Fragmentación de datos                                       │
│  • Sin conexión, no confiable (best effort)                     │
│                                                                 │
│  ICMP (Internet Control Message Protocol):                      │
│  • Mensajes de error y diagnóstico                              │
│  • Ping (echo request/reply)                                    │
│  • Traceroute (TTL exceeded)                                    │
│                                                                 │
│  ARP (Address Resolution Protocol):                             │
│  • Traduce IP → MAC                                             │
│  • Opera en capa 2/3 (entre Internet y Acceso)                  │
│                                                                 │
└─────────────────────────────────────────────────────────────────┘
```

#### Estructura del Paquete IP

```
 0                   1                   2                   3
 0 1 2 3 4 5 6 7 8 9 0 1 2 3 4 5 6 7 8 9 0 1 2 3 4 5 6 7 8 9 0 1
├─┼─┼─┼─┼─┼─┼─┼─┼─┼─┼─┼─┼─┼─┼─┼─┼─┼─┼─┼─┼─┼─┼─┼─┼─┼─┼─┼─┼─┼─┼─┼─┤
│Version│  IHL  │    ToS        │          Total Length         │
├───────┴───────┼───────────────┼───────────────────────────────┤
│     Identification            │Flags│    Fragment Offset      │
├───────────────┼───────────────┼─────┴─────────────────────────┤
│      TTL      │   Protocol    │       Header Checksum         │
├───────────────┴───────────────┴───────────────────────────────┤
│                       Source IP Address                       │
├───────────────────────────────────────────────────────────────┤
│                    Destination IP Address                     │
├───────────────────────────────────────────────────────────────┤
│                            Data...                            │
└───────────────────────────────────────────────────────────────┘
```

---

### Capa 1: Acceso a Red

```
┌─────────────────────────────────────────────────────────────────┐
│  CAPA 1 - ACCESO A RED (Network Access / Link)                  │
├─────────────────────────────────────────────────────────────────┤
│                                                                 │
│  Combina las capas 1 y 2 de OSI                                 │
│                                                                 │
│  Tecnologías:                                                   │
│  • Ethernet (802.3) - Redes cableadas                           │
│  • WiFi (802.11) - Redes inalámbricas                           │
│  • PPP - Conexiones punto a punto                               │
│  • DSL, Cable, Fibra                                            │
│                                                                 │
│  Direccionamiento MAC:                                          │
│  • 48 bits (6 bytes)                                            │
│  • Formato: AA:BB:CC:DD:EE:FF                                   │
│  • Primeros 3 bytes: OUI (fabricante)                           │
│  • Últimos 3 bytes: Identificador único                         │
│                                                                 │
└─────────────────────────────────────────────────────────────────┘
```

---

## 🔌 Puertos Importantes para Pentesting

```
┌──────────────────────────────────────────────────────────────────┐
│  PUERTOS WELL-KNOWN (0-1023)                                     │
├───────┬──────────────────────────────────────────────────────────┤
│  20   │  FTP Data                                                │
│  21   │  FTP Control                                             │
│  22   │  SSH                                                     │
│  23   │  Telnet                                                  │
│  25   │  SMTP                                                    │
│  53   │  DNS                                                     │
│  80   │  HTTP                                                    │
│  110  │  POP3                                                    │
│  135  │  MSRPC                                                   │
│  139  │  NetBIOS                                                 │
│  143  │  IMAP                                                    │
│  443  │  HTTPS                                                   │
│  445  │  SMB                                                     │
│  993  │  IMAPS                                                   │
│  995  │  POP3S                                                   │
├───────┴──────────────────────────────────────────────────────────┤
│  PUERTOS REGISTERED (1024-49151)                                 │
├───────┬──────────────────────────────────────────────────────────┤
│  1433 │  MSSQL                                                   │
│  1521 │  Oracle                                                  │
│  3306 │  MySQL                                                   │
│  3389 │  RDP                                                     │
│  5432 │  PostgreSQL                                              │
│  5900 │  VNC                                                     │
│  6379 │  Redis                                                   │
│  8080 │  HTTP Alternativo                                        │
│  8443 │  HTTPS Alternativo                                       │
│  27017│  MongoDB                                                 │
└───────┴──────────────────────────────────────────────────────────┘
```

---

## 📡 Flujo de Datos en TCP/IP

```
    ENVÍO                                           RECEPCIÓN
    ─────                                           ─────────

┌─────────────┐                              ┌─────────────┐
│  Aplicación │  Datos del usuario           │  Aplicación │
└──────┬──────┘                              └──────▲──────┘
       │                                            │
       ▼                                            │
┌─────────────┐                              ┌─────────────┐
│  Transporte │  + Puerto src/dst            │  Transporte │
└──────┬──────┘                              └──────▲──────┘
       │                                            │
       ▼                                            │
┌─────────────┐                              ┌─────────────┐
│  Internet   │  + IP src/dst                │  Internet   │
└──────┬──────┘                              └──────▲──────┘
       │                                            │
       ▼                                            │
┌─────────────┐                              ┌─────────────┐
│ Acceso Red  │  + MAC src/dst               │ Acceso Red  │
└──────┬──────┘                              └──────▲──────┘
       │                                            │
       └─────────────── MEDIO FÍSICO ───────────────┘
```

---

## 🎓 Ejercicio de Reflexión

1. ¿Por qué TCP/IP tiene menos capas que OSI?
2. ¿En qué capa opera Wireshark cuando captura tráfico?
3. Si un servidor no responde a ping pero sí a HTTP, ¿qué podría estar pasando?
4. ¿Cuál es la diferencia entre un puerto y una IP?

---

## 📚 Referencias

- RFC 791 - Internet Protocol
- RFC 793 - Transmission Control Protocol
- Stevens, W. R. - "TCP/IP Illustrated"

---

<p align="center">
  <a href="01-modelo-osi.md">← Anterior</a> |
  <a href="03-protocolos-esenciales.md">Siguiente: Protocolos Esenciales →</a>
</p>
