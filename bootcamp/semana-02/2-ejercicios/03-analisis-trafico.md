# 🔬 Ejercicio 03: Análisis de Tráfico

## Objetivo

Practicar la identificación de protocolos y patrones en capturas de red reales.

> **WHY:** Identificar protocolos es clave para encontrar vulnerabilidades.  
> **WHAT FOR:** Detectar credenciales, mapear servicios, encontrar anomalías.  
> **IMPACT:** Habilidad de análisis forense y detección de intrusiones.

---

## 🎯 Escenario de Práctica

Vamos a generar tráfico real en nuestro laboratorio y analizarlo.

### Preparación

1. Tener Kali Linux corriendo
2. Tener Metasploitable 2 corriendo (192.168.56.20)
3. Verificar conectividad entre ambas

```bash
# Desde Kali, verificar conexión a Metasploitable
ping -c 2 192.168.56.20
```

---

## 📡 Análisis 1: Three-Way Handshake TCP

### Generar el Tráfico

```bash
# Terminal 1: Iniciar Wireshark
wireshark -i eth1 &
# Filtro: tcp.flags.syn == 1 or tcp.flags.ack == 1

# Terminal 2: Conectar a Metasploitable via SSH
ssh msfadmin@192.168.56.20
# (Ctrl+C para cancelar después de ver el handshake)
```

### Identificar el Patrón

Busca estos tres paquetes:

```
┌─────────────────────────────────────────────────────────────────┐
│  THREE-WAY HANDSHAKE                                            │
├─────────────────────────────────────────────────────────────────┤
│                                                                 │
│  Paquete 1: [SYN]                                               │
│  ├── Source: 192.168.56.10 (Kali)                               │
│  ├── Dest: 192.168.56.20 (Metasploitable)                       │
│  ├── Flags: SYN                                                 │
│  └── Seq: 0 (relativo)                                          │
│                                                                 │
│  Paquete 2: [SYN, ACK]                                          │
│  ├── Source: 192.168.56.20                                      │
│  ├── Dest: 192.168.56.10                                        │
│  ├── Flags: SYN, ACK                                            │
│  └── Ack: 1                                                     │
│                                                                 │
│  Paquete 3: [ACK]                                               │
│  ├── Source: 192.168.56.10                                      │
│  ├── Dest: 192.168.56.20                                        │
│  ├── Flags: ACK                                                 │
│  └── Seq: 1, Ack: 1                                             │
│                                                                 │
│  ═══════════════════════════════════════════════════            │
│  CONEXIÓN ESTABLECIDA                                           │
│                                                                 │
└─────────────────────────────────────────────────────────────────┘
```

### Filtro Específico

```
tcp.flags.syn == 1 and tcp.flags.ack == 0    # Solo SYN inicial
tcp.flags.syn == 1 and tcp.flags.ack == 1    # Solo SYN-ACK
```

---

## 🔍 Análisis 2: Tráfico FTP (Credenciales en Claro)

### Generar el Tráfico

```bash
# Terminal 1: Wireshark con filtro: ftp

# Terminal 2: Conectar a FTP de Metasploitable
ftp 192.168.56.20
# Usuario: msfadmin
# Password: msfadmin
# Luego: quit
```

### Lo que Verás

```
┌─────────────────────────────────────────────────────────────────┐
│  CAPTURA FTP - CREDENCIALES VISIBLES                            │
├─────────────────────────────────────────────────────────────────┤
│                                                                 │
│  Request:  USER msfadmin                                        │
│  Response: 331 Please specify the password.                     │
│  Request:  PASS msfadmin          ← ⚠️ PASSWORD EN CLARO        │
│  Response: 230 Login successful.                                │
│                                                                 │
└─────────────────────────────────────────────────────────────────┘
```

### Usar TCP Stream

1. Clic derecho en cualquier paquete FTP
2. Seguir > TCP Stream
3. Verás toda la sesión FTP incluyendo credenciales

**Esto demuestra por qué FTP es inseguro y debería usarse SFTP/FTPS.**

---

## 📧 Análisis 3: Tráfico HTTP

### Generar el Tráfico

```bash
# Terminal 1: Wireshark con filtro: http

# Terminal 2: Acceder al servidor web de Metasploitable
curl http://192.168.56.20
curl http://192.168.56.20/mutillidae/
```

### Analizar Request y Response

**Request HTTP:**

```
GET / HTTP/1.1
Host: 192.168.56.20
User-Agent: curl/7.88.1
Accept: */*
```

**Response HTTP:**

```
HTTP/1.1 200 OK
Date: Sun, 08 Dec 2025 12:00:00 GMT
Server: Apache/2.2.8 (Ubuntu) DAV/2    ← Versión del servidor
Content-Type: text/html
...
```

### Información Útil

| Campo        | Valor de Ejemplo | Utilidad                     |
| ------------ | ---------------- | ---------------------------- |
| Server       | Apache/2.2.8     | Versión para buscar exploits |
| X-Powered-By | PHP/5.2.4        | Tecnología backend           |
| Set-Cookie   | PHPSESSID=...    | Tokens de sesión             |
| Content-Type | text/html        | Tipo de contenido            |

---

## 📡 Análisis 4: Resolución ARP

### Generar el Tráfico

```bash
# Terminal 1: Wireshark con filtro: arp

# Terminal 2: Limpiar caché ARP y hacer ping
sudo ip neigh flush all
ping -c 1 192.168.56.20
```

### Lo que Verás

```
┌─────────────────────────────────────────────────────────────────┐
│  INTERCAMBIO ARP                                                │
├─────────────────────────────────────────────────────────────────┤
│                                                                 │
│  Paquete 1: ARP Request (Broadcast)                             │
│  ├── Who has 192.168.56.20?                                     │
│  └── Tell 192.168.56.10                                         │
│                                                                 │
│  Paquete 2: ARP Reply (Unicast)                                 │
│  ├── 192.168.56.20 is at 08:00:27:xx:xx:xx                      │
│  └── (Dirección MAC del objetivo)                               │
│                                                                 │
└─────────────────────────────────────────────────────────────────┘
```

**Relevancia:** ARP Spoofing manipula estas respuestas para MITM.

---

## 🌐 Análisis 5: Consultas DNS

### Generar el Tráfico

```bash
# Terminal 1: Wireshark con filtro: dns

# Terminal 2: Consultas DNS
dig google.com
dig facebook.com A
dig gmail.com MX
```

### Estructura de Consulta DNS

```
┌─────────────────────────────────────────────────────────────────┐
│  CONSULTA DNS                                                   │
├─────────────────────────────────────────────────────────────────┤
│                                                                 │
│  Query (Request):                                               │
│  ├── Transaction ID: 0x1234                                     │
│  ├── Type: Standard query                                       │
│  ├── Queries: google.com: type A, class IN                      │
│  └── Destino: Puerto UDP 53                                     │
│                                                                 │
│  Response:                                                      │
│  ├── Transaction ID: 0x1234 (mismo)                             │
│  ├── Flags: Standard query response                             │
│  └── Answers: google.com: type A, class IN, addr 142.250.x.x    │
│                                                                 │
└─────────────────────────────────────────────────────────────────┘
```

---

## 🔐 Análisis 6: Tráfico Telnet (Credenciales en Claro)

### Generar el Tráfico

```bash
# Terminal 1: Wireshark con filtro: telnet

# Terminal 2: Conectar via Telnet
telnet 192.168.56.20
# Usuario: msfadmin
# Password: msfadmin
# Luego: exit
```

### Usar TCP Stream

1. Clic derecho en un paquete Telnet
2. Seguir > TCP Stream

**Verás cada carácter de la contraseña transmitido individualmente.**

```
m
s
f
a
d
m
i
n
```

---

## 🎯 Análisis 7: Escaneo de Puertos

### Generar el Tráfico

```bash
# Terminal 1: Wireshark SIN filtro (capturar todo)

# Terminal 2: Escaneo con nmap
nmap -sT 192.168.56.20 -p 21-25
```

### Identificar el Patrón

**Puerto Abierto:**

```
→ SYN
← SYN-ACK    ✓ Puerto abierto
→ ACK
→ RST        (cierra conexión)
```

**Puerto Cerrado:**

```
→ SYN
← RST-ACK    ✗ Puerto cerrado
```

**Filtro para ver solo SYN:**

```
tcp.flags.syn == 1 and tcp.flags.ack == 0
```

---

## 📊 Resumen de Patrones

```
┌─────────────────────────────────────────────────────────────────┐
│  PATRONES A RECONOCER                                           │
├───────────────────┬─────────────────────────────────────────────┤
│ Handshake TCP     │ SYN → SYN-ACK → ACK                         │
│ Puerto abierto    │ Responde SYN-ACK                            │
│ Puerto cerrado    │ Responde RST                                │
│ DNS Query         │ UDP 53, Query + Response                    │
│ HTTP Request      │ GET/POST + Host + User-Agent                │
│ FTP Login         │ USER xxx, PASS xxx (texto plano)            │
│ ARP               │ Who has? → is at MAC                        │
│ Escaneo nmap      │ Muchos SYN a diferentes puertos             │
└───────────────────┴─────────────────────────────────────────────┘
```

---

## 🎓 Ejercicio Final: Análisis Completo

1. **Inicia Wireshark** sin filtro
2. **Genera tráfico mixto:**

```bash
# Todo en secuencia
ping -c 2 192.168.56.20
curl http://192.168.56.20
ftp 192.168.56.20   # login y quit
nmap -sT 192.168.56.20 -p 22,80
```

3. **Detén la captura**
4. **Identifica cada tipo de tráfico** usando filtros:

   - ICMP (ping)
   - HTTP
   - FTP (busca credenciales)
   - TCP SYN (escaneo)

5. **Responde:**
   - ¿Cuántos paquetes ICMP capturaste?
   - ¿Qué versión de Apache tiene Metasploitable?
   - ¿Pudiste ver las credenciales FTP?
   - ¿Qué puertos encontró abiertos el escaneo?

---

## 🎯 Checklist de Completado

- [ ] Identificar Three-Way Handshake
- [ ] Capturar credenciales FTP en texto plano
- [ ] Analizar headers HTTP (versión de servidor)
- [ ] Ver intercambio ARP
- [ ] Capturar consultas DNS
- [ ] Identificar patrón de escaneo de puertos
- [ ] Usar TCP Stream para reconstruir sesiones

---

<p align="center">
  <a href="02-wireshark-basico.md">← Anterior</a> |
  <a href="04-dns-en-accion.md">Siguiente: DNS en Acción →</a>
</p>
