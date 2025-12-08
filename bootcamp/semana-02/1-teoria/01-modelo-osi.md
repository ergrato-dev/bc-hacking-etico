# 🌐 Modelo OSI: Las 7 Capas

<p align="center">
  <img src="../0-assets/01-modelo-osi-capas.svg" alt="Las 7 capas del modelo OSI" width="100%">
</p>

## Introducción

El **modelo OSI** (Open Systems Interconnection) es un modelo conceptual que describe cómo los datos viajan a través de una red, dividiendo el proceso en **7 capas**.

> **WHY:** Entender OSI es fundamental para analizar y atacar redes.  
> **WHAT FOR:** Identificar en qué capa ocurren los ataques y defensas.  
> **IMPACT:** Base teórica para todo el hacking de redes.

---

## 📚 Historia del Modelo OSI

- Creado por la **ISO** (International Organization for Standardization) en 1984
- Diseñado para estandarizar la comunicación entre sistemas
- Modelo de **referencia** (no implementación)
- Ayuda a entender y diagnosticar problemas de red

---

## 🏗️ Las 7 Capas del Modelo OSI

```
┌─────────────────────────────────────────────────────────────────┐
│                      MODELO OSI                                 │
├─────────────────────────────────────────────────────────────────┤
│  7. Aplicación    │  HTTP, FTP, SMTP, DNS     │  Datos          │
├───────────────────┼───────────────────────────┼─────────────────┤
│  6. Presentación  │  SSL/TLS, JPEG, ASCII     │  Datos          │
├───────────────────┼───────────────────────────┼─────────────────┤
│  5. Sesión        │  NetBIOS, RPC             │  Datos          │
├───────────────────┼───────────────────────────┼─────────────────┤
│  4. Transporte    │  TCP, UDP                 │  Segmentos      │
├───────────────────┼───────────────────────────┼─────────────────┤
│  3. Red           │  IP, ICMP, ARP            │  Paquetes       │
├───────────────────┼───────────────────────────┼─────────────────┤
│  2. Enlace        │  Ethernet, WiFi, MAC      │  Tramas         │
├───────────────────┼───────────────────────────┼─────────────────┤
│  1. Física        │  Cables, Señales, Voltaje │  Bits           │
└─────────────────────────────────────────────────────────────────┘
```

---

## 📖 Detalle de Cada Capa

### Capa 7: Aplicación

```
┌─────────────────────────────────────────────────────────────────┐
│  CAPA 7 - APLICACIÓN                                            │
├─────────────────────────────────────────────────────────────────┤
│  Función: Interfaz entre el usuario y la red                   │
│  Protocolos: HTTP, HTTPS, FTP, SMTP, DNS, SSH, Telnet          │
│  PDU: Datos                                                     │
│  Dispositivos: Aplicaciones, navegadores, clientes email        │
└─────────────────────────────────────────────────────────────────┘
```

**Relevancia para hacking:**

- Ataques web (SQLi, XSS)
- Fuerza bruta a servicios (SSH, FTP)
- Phishing

---

### Capa 6: Presentación

```
┌─────────────────────────────────────────────────────────────────┐
│  CAPA 6 - PRESENTACIÓN                                          │
├─────────────────────────────────────────────────────────────────┤
│  Función: Traducción, cifrado, compresión de datos             │
│  Protocolos: SSL/TLS, JPEG, GIF, MPEG, ASCII, EBCDIC           │
│  PDU: Datos                                                     │
│  Acciones: Encriptación, formateo, serialización               │
└─────────────────────────────────────────────────────────────────┘
```

**Relevancia para hacking:**

- Ataques a SSL/TLS (POODLE, Heartbleed)
- Análisis de cifrado débil
- Manipulación de formatos de datos

---

### Capa 5: Sesión

```
┌─────────────────────────────────────────────────────────────────┐
│  CAPA 5 - SESIÓN                                                │
├─────────────────────────────────────────────────────────────────┤
│  Función: Establecer, mantener y terminar sesiones             │
│  Protocolos: NetBIOS, RPC, PPTP, L2TP                          │
│  PDU: Datos                                                     │
│  Acciones: Sincronización, checkpoints, recuperación           │
└─────────────────────────────────────────────────────────────────┘
```

**Relevancia para hacking:**

- Session hijacking
- Ataques a tokens de sesión
- Explotación de NetBIOS

---

### Capa 4: Transporte

```
┌─────────────────────────────────────────────────────────────────┐
│  CAPA 4 - TRANSPORTE                                            │
├─────────────────────────────────────────────────────────────────┤
│  Función: Entrega confiable de datos extremo a extremo         │
│  Protocolos: TCP, UDP, SCTP                                    │
│  PDU: Segmentos (TCP) / Datagramas (UDP)                       │
│  Acciones: Puertos, control de flujo, retransmisión            │
└─────────────────────────────────────────────────────────────────┘
```

**TCP vs UDP:**

| Característica | TCP                  | UDP                  |
| -------------- | -------------------- | -------------------- |
| Conexión       | Orientado a conexión | Sin conexión         |
| Confiabilidad  | Garantiza entrega    | No garantiza         |
| Orden          | Mantiene orden       | Sin orden            |
| Velocidad      | Más lento            | Más rápido           |
| Uso            | HTTP, SSH, FTP       | DNS, VoIP, streaming |

**Relevancia para hacking:**

- Escaneo de puertos (nmap)
- SYN flood attacks
- UDP amplification attacks

---

### Capa 3: Red

```
┌─────────────────────────────────────────────────────────────────┐
│  CAPA 3 - RED                                                   │
├─────────────────────────────────────────────────────────────────┤
│  Función: Enrutamiento y direccionamiento lógico               │
│  Protocolos: IP, ICMP, ARP, RARP, OSPF, BGP                    │
│  PDU: Paquetes                                                  │
│  Dispositivos: Routers, switches L3                             │
└─────────────────────────────────────────────────────────────────┘
```

**Relevancia para hacking:**

- IP spoofing
- ARP poisoning
- ICMP tunneling
- Enumeración de redes

---

### Capa 2: Enlace de Datos

```
┌─────────────────────────────────────────────────────────────────┐
│  CAPA 2 - ENLACE DE DATOS                                       │
├─────────────────────────────────────────────────────────────────┤
│  Función: Transferencia de datos entre nodos adyacentes        │
│  Protocolos: Ethernet, WiFi (802.11), PPP, HDLC                │
│  PDU: Tramas (Frames)                                           │
│  Dispositivos: Switches, bridges, NICs                          │
└─────────────────────────────────────────────────────────────────┘
```

**Subcapas:**

- **LLC** (Logical Link Control): Control de errores
- **MAC** (Media Access Control): Direcciones físicas

**Relevancia para hacking:**

- MAC spoofing
- ARP spoofing
- VLAN hopping
- Ataques WiFi

---

### Capa 1: Física

```
┌─────────────────────────────────────────────────────────────────┐
│  CAPA 1 - FÍSICA                                                │
├─────────────────────────────────────────────────────────────────┤
│  Función: Transmisión de bits a través del medio físico        │
│  Elementos: Cables, conectores, señales eléctricas/ópticas     │
│  PDU: Bits                                                      │
│  Dispositivos: Hubs, repetidores, cables, NICs                  │
└─────────────────────────────────────────────────────────────────┘
```

**Relevancia para hacking:**

- Wiretapping (interceptación física)
- Jamming (interferencia)
- Keyloggers de hardware

---

## 🧠 Mnemotécnicos para Recordar

### De arriba hacia abajo (7→1):

```
"All People Seem To Need Data Processing"

A - Application
P - Presentation
S - Session
T - Transport
N - Network
D - Data Link
P - Physical
```

### De abajo hacia arriba (1→7):

```
"Please Do Not Throw Sausage Pizza Away"

P - Physical
D - Data Link
N - Network
T - Transport
S - Session
P - Presentation
A - Application
```

---

## 🔒 Ataques por Capa

| Capa                | Ataques Comunes                            |
| ------------------- | ------------------------------------------ |
| **7. Aplicación**   | SQLi, XSS, CSRF, phishing                  |
| **6. Presentación** | SSL stripping, downgrade attacks           |
| **5. Sesión**       | Session hijacking, session fixation        |
| **4. Transporte**   | SYN flood, port scanning                   |
| **3. Red**          | IP spoofing, ICMP attacks, routing attacks |
| **2. Enlace**       | ARP spoofing, MAC flooding, VLAN hopping   |
| **1. Física**       | Wiretapping, jamming, hardware keyloggers  |

---

## 📊 Encapsulación de Datos

```
            ENVÍO (Encapsulación)
            ─────────────────────►

┌─────────────────────────────────────────────────────────────────┐
│ App     │                    [DATOS]                            │
├─────────┼───────────────────────────────────────────────────────┤
│ Trans   │              [TCP][DATOS]                             │
├─────────┼───────────────────────────────────────────────────────┤
│ Red     │         [IP][TCP][DATOS]                              │
├─────────┼───────────────────────────────────────────────────────┤
│ Enlace  │    [ETH][IP][TCP][DATOS][FCS]                         │
├─────────┼───────────────────────────────────────────────────────┤
│ Física  │  101010101010101010101010101010                       │
└─────────────────────────────────────────────────────────────────┘

            ◄─────────────────────
            RECEPCIÓN (Desencapsulación)
```

---

## 🎓 Ejercicio de Reflexión

1. ¿En qué capa trabaja un router? ¿Y un switch?
2. Si capturas tráfico con Wireshark, ¿qué capas puedes ver?
3. Un ataque de phishing, ¿en qué capa ocurre principalmente?
4. ¿Por qué TCP es más confiable que UDP?

---

## 📚 Referencias

- ISO/IEC 7498-1:1994 - OSI Basic Reference Model
- Tanenbaum, A. - "Computer Networks"
- CompTIA Network+ Study Guide

---

<p align="center">
  <a href="../README.md">← Índice</a> |
  <a href="02-modelo-tcpip.md">Siguiente: Modelo TCP/IP →</a>
</p>
