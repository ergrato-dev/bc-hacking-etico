# 🔌 Protocolos Esenciales

<p align="center">
  <img src="../0-assets/03-protocolos-red.svg" alt="Protocolos de Red" width="100%">
</p>

## Introducción

Los **protocolos** son reglas que definen cómo se comunican los dispositivos en una red. Conocerlos es esencial para entender qué está pasando en el tráfico.

> **WHY:** Cada servicio usa protocolos específicos que pueden tener vulnerabilidades.  
> **WHAT FOR:** Identificar servicios, analizar tráfico y encontrar vectores de ataque.  
> **IMPACT:** Capacidad de analizar y explotar comunicaciones de red.

---

## 📡 Protocolos de Capa de Transporte

### TCP (Transmission Control Protocol)

```
┌─────────────────────────────────────────────────────────────────┐
│  TCP - Protocolo de Control de Transmisión                      │
├─────────────────────────────────────────────────────────────────┤
│  ✅ Orientado a conexión (3-way handshake)                      │
│  ✅ Entrega garantizada y ordenada                              │
│  ✅ Control de flujo y congestión                               │
│  ❌ Mayor overhead y latencia                                   │
├─────────────────────────────────────────────────────────────────┤
│  Usos: HTTP, HTTPS, SSH, FTP, SMTP, bases de datos              │
└─────────────────────────────────────────────────────────────────┘
```

**Flags TCP importantes:**

| Flag | Nombre      | Función                     |
| ---- | ----------- | --------------------------- |
| SYN  | Synchronize | Iniciar conexión            |
| ACK  | Acknowledge | Confirmar recepción         |
| FIN  | Finish      | Terminar conexión           |
| RST  | Reset       | Reiniciar conexión          |
| PSH  | Push        | Enviar datos inmediatamente |
| URG  | Urgent      | Datos urgentes              |

**Relevancia para hacking:**

- Escaneo SYN (half-open scan)
- Escaneo de puertos TCP Connect
- Ataques SYN Flood (DoS)

---

### UDP (User Datagram Protocol)

```
┌─────────────────────────────────────────────────────────────────┐
│  UDP - Protocolo de Datagramas de Usuario                       │
├─────────────────────────────────────────────────────────────────┤
│  ❌ Sin conexión (connectionless)                               │
│  ❌ No garantiza entrega ni orden                               │
│  ✅ Menor overhead, más rápido                                  │
│  ✅ Ideal para streaming y tiempo real                          │
├─────────────────────────────────────────────────────────────────┤
│  Usos: DNS, DHCP, VoIP, streaming, gaming online                │
└─────────────────────────────────────────────────────────────────┘
```

**Relevancia para hacking:**

- Escaneo UDP (más lento, menos confiable)
- Ataques de amplificación (DNS, NTP)
- Spoofing más fácil (sin handshake)

---

## 🌐 Protocolos de Capa de Aplicación

### HTTP/HTTPS (Puertos 80/443)

```
┌─────────────────────────────────────────────────────────────────┐
│  HTTP - HyperText Transfer Protocol                             │
├─────────────────────────────────────────────────────────────────┤
│  Protocolo base de la web                                       │
│  Stateless (sin estado)                                         │
│  Texto plano (HTTP) vs Cifrado (HTTPS)                          │
└─────────────────────────────────────────────────────────────────┘
```

**Métodos HTTP:**

| Método  | Uso                 | Seguridad                  |
| ------- | ------------------- | -------------------------- |
| GET     | Obtener recursos    | Parámetros visibles en URL |
| POST    | Enviar datos        | Datos en body              |
| PUT     | Actualizar recursos | Puede ser peligroso        |
| DELETE  | Eliminar recursos   | Muy peligroso si expuesto  |
| HEAD    | Solo headers        | Reconocimiento             |
| OPTIONS | Métodos permitidos  | Enumeración                |

**Códigos de respuesta importantes:**

```
1xx - Informativo
2xx - Éxito (200 OK, 201 Created)
3xx - Redirección (301, 302, 304)
4xx - Error del cliente (400, 401, 403, 404)
5xx - Error del servidor (500, 502, 503)
```

**Relevancia para hacking:**

- Inyecciones (SQLi, XSS, Command Injection)
- Bypass de autenticación
- Information disclosure en headers
- SSL/TLS attacks

---

### DNS (Puerto 53)

<p align="center">
  <img src="../0-assets/06-dns-resolucion.svg" alt="Resolución DNS" width="100%">
</p>

```
┌─────────────────────────────────────────────────────────────────┐
│  DNS - Domain Name System                                       │
├─────────────────────────────────────────────────────────────────┤
│  Traduce nombres de dominio a IPs                               │
│  Sistema jerárquico distribuido                                 │
│  Usa UDP (consultas) y TCP (transferencias de zona)             │
└─────────────────────────────────────────────────────────────────┘
```

**Tipos de registros DNS:**

| Tipo  | Función    | Ejemplo                        |
| ----- | ---------- | ------------------------------ |
| A     | IPv4       | ejemplo.com → 192.168.1.1      |
| AAAA  | IPv6       | ejemplo.com → 2001:db8::1      |
| CNAME | Alias      | www → ejemplo.com              |
| MX    | Correo     | ejemplo.com → mail.ejemplo.com |
| NS    | Nameserver | ejemplo.com → ns1.ejemplo.com  |
| TXT   | Texto/SPF  | Verificaciones, SPF, DKIM      |
| PTR   | Reverso    | IP → nombre                    |
| SOA   | Autoridad  | Información de zona            |

**Proceso de resolución DNS:**

```
┌─────────┐     ┌──────────────┐     ┌──────────────┐
│ Cliente │────►│  DNS Local   │────►│  Root DNS    │
│         │     │  (Resolver)  │     │  (.)         │
└─────────┘     └──────────────┘     └──────┬───────┘
                       │                     │
                       │              ┌──────▼───────┐
                       │              │  TLD DNS     │
                       │              │  (.com)      │
                       │              └──────┬───────┘
                       │                     │
                       │              ┌──────▼───────┐
                       ◄──────────────│ Authoritative│
                                      │  DNS         │
                                      └──────────────┘
```

**Relevancia para hacking:**

- DNS enumeration (subdominios)
- DNS zone transfer (AXFR)
- DNS spoofing/poisoning
- DNS tunneling

---

### DHCP (Puertos 67/68)

```
┌─────────────────────────────────────────────────────────────────┐
│  DHCP - Dynamic Host Configuration Protocol                     │
├─────────────────────────────────────────────────────────────────┤
│  Asigna IPs automáticamente a dispositivos                      │
│  También proporciona: Gateway, DNS, máscara                     │
│  Usa UDP                                                        │
└─────────────────────────────────────────────────────────────────┘
```

**Proceso DORA:**

```
Cliente                                 Servidor DHCP
   │                                         │
   │ ────── DISCOVER (broadcast) ─────────► │
   │                                         │
   │ ◄────── OFFER (unicast) ───────────── │
   │                                         │
   │ ────── REQUEST (broadcast) ──────────► │
   │                                         │
   │ ◄────── ACK (unicast) ─────────────── │
   │                                         │
   │        IP asignada                      │
```

**Relevancia para hacking:**

- DHCP starvation (agotar IPs)
- Rogue DHCP server (MITM)
- Information gathering

---

### ARP (Capa 2/3)

```
┌─────────────────────────────────────────────────────────────────┐
│  ARP - Address Resolution Protocol                              │
├─────────────────────────────────────────────────────────────────┤
│  Traduce direcciones IP a direcciones MAC                       │
│  Opera en red local (mismo segmento)                            │
│  Sin autenticación (vulnerable a spoofing)                      │
└─────────────────────────────────────────────────────────────────┘
```

**Funcionamiento:**

```
Host A (192.168.1.10)                    Host B (192.168.1.20)
MAC: AA:AA:AA:AA:AA:AA                   MAC: BB:BB:BB:BB:BB:BB
        │                                         │
        │ ─── ARP Request (broadcast) ──────────► │
        │     "¿Quién tiene 192.168.1.20?"        │
        │                                         │
        │ ◄── ARP Reply (unicast) ─────────────── │
        │     "Yo soy, mi MAC es BB:BB:BB..."     │
        │                                         │
```

**Relevancia para hacking:**

- ARP Spoofing/Poisoning (MITM)
- Captura de tráfico en LAN
- Session hijacking

---

### SSH (Puerto 22)

```
┌─────────────────────────────────────────────────────────────────┐
│  SSH - Secure Shell                                             │
├─────────────────────────────────────────────────────────────────┤
│  Acceso remoto cifrado                                          │
│  Reemplaza a Telnet (inseguro)                                  │
│  Soporta autenticación por password y claves                    │
└─────────────────────────────────────────────────────────────────┘
```

**Relevancia para hacking:**

- Fuerza bruta a credenciales
- Enumeración de usuarios
- Port forwarding/tunneling
- Exploits a versiones vulnerables

---

### FTP (Puertos 20/21)

```
┌─────────────────────────────────────────────────────────────────┐
│  FTP - File Transfer Protocol                                   │
├─────────────────────────────────────────────────────────────────┤
│  Transferencia de archivos                                      │
│  Puerto 21: Control / Puerto 20: Datos                          │
│  ⚠️ Credenciales en texto plano                                 │
└─────────────────────────────────────────────────────────────────┘
```

**Modos de FTP:**

- **Activo:** Servidor inicia conexión de datos
- **Pasivo:** Cliente inicia conexión de datos

**Relevancia para hacking:**

- Acceso anónimo
- Sniffing de credenciales
- Exploits (vsftpd 2.3.4 backdoor)
- Subida de archivos maliciosos

---

### SMB (Puerto 445)

```
┌─────────────────────────────────────────────────────────────────┐
│  SMB - Server Message Block                                     │
├─────────────────────────────────────────────────────────────────┤
│  Compartir archivos en Windows                                  │
│  También usado para impresoras y pipes                          │
│  Historial de vulnerabilidades graves                           │
└─────────────────────────────────────────────────────────────────┘
```

**Relevancia para hacking:**

- EternalBlue (MS17-010)
- Null sessions
- Enumeración de shares
- Pass-the-hash attacks

---

### SMTP (Puerto 25)

```
┌─────────────────────────────────────────────────────────────────┐
│  SMTP - Simple Mail Transfer Protocol                           │
├─────────────────────────────────────────────────────────────────┤
│  Envío de correos electrónicos                                  │
│  Texto plano (sin STARTTLS)                                     │
│  Puede permitir relay abierto                                   │
└─────────────────────────────────────────────────────────────────┘
```

**Relevancia para hacking:**

- Email spoofing
- Open relay abuse
- User enumeration (VRFY, EXPN)
- Phishing

---

### ICMP

```
┌─────────────────────────────────────────────────────────────────┐
│  ICMP - Internet Control Message Protocol                       │
├─────────────────────────────────────────────────────────────────┤
│  Mensajes de diagnóstico y error                                │
│  Usado por ping y traceroute                                    │
│  No tiene puertos (opera en capa 3)                             │
└─────────────────────────────────────────────────────────────────┘
```

**Tipos ICMP importantes:**

| Tipo | Código | Descripción                |
| ---- | ------ | -------------------------- |
| 0    | 0      | Echo Reply (ping response) |
| 3    | x      | Destination Unreachable    |
| 5    | x      | Redirect                   |
| 8    | 0      | Echo Request (ping)        |
| 11   | 0      | Time Exceeded (traceroute) |

**Relevancia para hacking:**

- Host discovery (ping sweep)
- OS fingerprinting
- ICMP tunneling
- Smurf attack

---

## 📊 Resumen de Puertos por Servicio

```
┌─────────────────────────────────────────────────────────────────┐
│  PUERTOS MÁS ATACADOS                                           │
├───────┬───────────┬─────────────────────────────────────────────┤
│ Puerto│ Servicio  │ Vulnerabilidades comunes                    │
├───────┼───────────┼─────────────────────────────────────────────┤
│ 21    │ FTP       │ Anónimo, credenciales planas, backdoors     │
│ 22    │ SSH       │ Brute force, versiones antiguas             │
│ 23    │ Telnet    │ Sin cifrado, obsoleto                       │
│ 25    │ SMTP      │ Open relay, spoofing                        │
│ 53    │ DNS       │ Zone transfer, tunneling                    │
│ 80    │ HTTP      │ Web vulns (SQLi, XSS, etc.)                 │
│ 110   │ POP3      │ Credenciales planas                         │
│ 139   │ NetBIOS   │ Null sessions, enumeration                  │
│ 143   │ IMAP      │ Credenciales planas                         │
│ 443   │ HTTPS     │ SSL/TLS vulns, web vulns                    │
│ 445   │ SMB       │ EternalBlue, enumeration                    │
│ 3306  │ MySQL     │ Auth bypass, injection                      │
│ 3389  │ RDP       │ BlueKeep, brute force                       │
└───────┴───────────┴─────────────────────────────────────────────┘
```

---

## 🎓 Ejercicio de Reflexión

1. ¿Por qué DNS usa tanto UDP como TCP?
2. ¿Qué protocolo usarías para transferir un archivo grande de forma segura?
3. ¿Por qué ARP spoofing solo funciona en la red local?
4. ¿Cuál es el riesgo de usar FTP en lugar de SFTP?

---

## 📚 Referencias

- RFCs de cada protocolo
- Wireshark Protocol Reference
- "Network Security Assessment" - O'Reilly

---

<p align="center">
  <a href="02-modelo-tcpip.md">← Anterior</a> |
  <a href="04-direccionamiento-ip.md">Siguiente: Direccionamiento IP →</a>
</p>
