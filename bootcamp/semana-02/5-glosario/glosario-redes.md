# 📖 Glosario de Redes - Semana 02

## A

### ACK (Acknowledgment)

**Definición:** Flag TCP que confirma la recepción de datos.  
**Contexto:** Parte del Three-Way Handshake y comunicación TCP.  
**Ejemplo:** `TCP: [ACK] Seq=1 Ack=1`

### ARP (Address Resolution Protocol)

**Definición:** Protocolo que mapea direcciones IP a direcciones MAC.  
**Contexto:** Capa 2 del modelo OSI, necesario para comunicación en LAN.  
**Ejemplo:** "Who has 192.168.1.1? Tell 192.168.1.10"

### AXFR (Zone Transfer)

**Definición:** Tipo de consulta DNS para transferir todos los registros de una zona.  
**Contexto:** Usado para replicar DNS, pero puede exponer información si está mal configurado.  
**Ejemplo:** `dig axfr @ns1.example.com example.com`

---

## B

### Bandwidth

**Definición:** Capacidad máxima de transmisión de datos de un enlace.  
**Contexto:** Se mide en bits por segundo (bps, Mbps, Gbps).  
**Ejemplo:** "Una conexión de 100 Mbps"

### Broadcast

**Definición:** Transmisión de datos a todos los hosts de una red.  
**Contexto:** Dirección MAC: FF:FF:FF:FF:FF:FF, IP: 255.255.255.255  
**Ejemplo:** Peticiones ARP usan broadcast

---

## C

### CIDR (Classless Inter-Domain Routing)

**Definición:** Notación para especificar rangos de direcciones IP.  
**Contexto:** Reemplazó las clases A, B, C tradicionales.  
**Ejemplo:** 192.168.1.0/24 = 256 direcciones

### Checksum

**Definición:** Valor calculado para verificar integridad de datos.  
**Contexto:** Presente en headers TCP, UDP, IP.  
**Ejemplo:** Si el checksum no coincide, el paquete se descarta

### CNAME (Canonical Name)

**Definición:** Registro DNS que crea un alias de un nombre a otro.  
**Contexto:** www.example.com puede ser CNAME de example.com  
**Ejemplo:** `www IN CNAME example.com.`

---

## D

### DHCP (Dynamic Host Configuration Protocol)

**Definición:** Protocolo que asigna IPs automáticamente a hosts.  
**Contexto:** Puerto UDP 67 (servidor) y 68 (cliente).  
**Ejemplo:** Tu laptop recibe IP del router vía DHCP

### DNS (Domain Name System)

**Definición:** Sistema que traduce nombres de dominio a direcciones IP.  
**Contexto:** Puerto 53 (UDP/TCP), jerárquico y distribuido.  
**Ejemplo:** google.com → 142.250.185.78

### Datagram

**Definición:** Unidad de datos en protocolos sin conexión (UDP, IP).  
**Contexto:** No garantiza entrega ni orden.  
**Ejemplo:** Un paquete UDP es un datagrama

---

## E

### Encapsulación

**Definición:** Proceso de agregar headers a los datos en cada capa.  
**Contexto:** Datos → Segmento → Paquete → Frame → Bits  
**Ejemplo:** HTTP se encapsula en TCP, que se encapsula en IP, etc.

### Ethernet

**Definición:** Tecnología de red local más común (IEEE 802.3).  
**Contexto:** Capa 2, usa direcciones MAC.  
**Ejemplo:** Cable RJ-45, velocidades 10/100/1000/10000 Mbps

---

## F

### Firewall

**Definición:** Sistema que filtra tráfico de red según reglas.  
**Contexto:** Puede ser hardware o software, filtra por IP/puerto/protocolo.  
**Ejemplo:** iptables en Linux, Windows Firewall

### Frame

**Definición:** Unidad de datos de la capa 2 (Enlace de Datos).  
**Contexto:** Contiene direcciones MAC origen y destino.  
**Ejemplo:** Ethernet frame incluye preámbulo, header, datos, FCS

### FTP (File Transfer Protocol)

**Definición:** Protocolo para transferencia de archivos.  
**Contexto:** Puerto 21 (control) y 20 (datos), texto plano (inseguro).  
**Ejemplo:** `ftp 192.168.1.1`

---

## G

### Gateway

**Definición:** Dispositivo que conecta redes diferentes.  
**Contexto:** Generalmente el router, punto de salida de la red local.  
**Ejemplo:** 192.168.1.1 suele ser el gateway en redes domésticas

---

## H

### Handshake

**Definición:** Intercambio inicial de mensajes para establecer conexión.  
**Contexto:** TCP usa Three-Way Handshake (SYN, SYN-ACK, ACK).  
**Ejemplo:** Necesario antes de transmitir datos en TCP

### Header

**Definición:** Metadatos al inicio de un paquete/segmento/frame.  
**Contexto:** Contiene información de control (IPs, puertos, flags, etc.).  
**Ejemplo:** Header IP tiene 20+ bytes con TTL, checksum, direcciones, etc.

### Host

**Definición:** Cualquier dispositivo con dirección IP en una red.  
**Contexto:** Puede ser servidor, cliente, impresora, IoT, etc.  
**Ejemplo:** Tu laptop es un host

### HTTP (Hypertext Transfer Protocol)

**Definición:** Protocolo de comunicación web.  
**Contexto:** Puerto 80 (HTTP) o 443 (HTTPS), texto plano.  
**Ejemplo:** `GET / HTTP/1.1`

---

## I

### ICMP (Internet Control Message Protocol)

**Definición:** Protocolo para mensajes de control y diagnóstico.  
**Contexto:** Usado por ping y traceroute.  
**Ejemplo:** Echo Request/Reply (ping)

### IP (Internet Protocol)

**Definición:** Protocolo de capa 3 que direcciona paquetes.  
**Contexto:** IPv4 (32 bits) e IPv6 (128 bits).  
**Ejemplo:** 192.168.1.1 (IPv4), 2001:db8::1 (IPv6)

---

## L

### LAN (Local Area Network)

**Definición:** Red de área local.  
**Contexto:** Típicamente una oficina, casa, edificio.  
**Ejemplo:** Tu red doméstica es una LAN

### Latencia

**Definición:** Tiempo que tarda un paquete en ir de origen a destino.  
**Contexto:** Se mide en milisegundos (ms).  
**Ejemplo:** `ping google.com` muestra latencia

### Loopback

**Definición:** Dirección especial que refiere al propio host.  
**Contexto:** 127.0.0.1 en IPv4, ::1 en IPv6.  
**Ejemplo:** `ping 127.0.0.1` hace ping a ti mismo

---

## M

### MAC Address (Media Access Control)

**Definición:** Dirección física única de una interfaz de red.  
**Contexto:** 48 bits, formato XX:XX:XX:XX:XX:XX.  
**Ejemplo:** 08:00:27:12:34:56

### MTU (Maximum Transmission Unit)

**Definición:** Tamaño máximo de paquete que puede transmitirse.  
**Contexto:** Ethernet típico: 1500 bytes.  
**Ejemplo:** Paquetes mayores se fragmentan

### MX (Mail Exchange)

**Definición:** Registro DNS que indica servidores de correo.  
**Contexto:** Incluye prioridad (menor = mayor prioridad).  
**Ejemplo:** `example.com MX 10 mail.example.com`

---

## N

### NAT (Network Address Translation)

**Definición:** Técnica que traduce IPs privadas a públicas.  
**Contexto:** Permite que múltiples hosts compartan una IP pública.  
**Ejemplo:** Tu router hace NAT para tu red doméstica

### Netmask

**Definición:** Máscara que define qué parte de IP es red y cuál es host.  
**Contexto:** 255.255.255.0 = /24 = 254 hosts.  
**Ejemplo:** 192.168.1.0/255.255.255.0

### NS (Name Server)

**Definición:** Registro DNS que indica servidores DNS autoritativos.  
**Contexto:** Define quién responde consultas para un dominio.  
**Ejemplo:** `example.com NS ns1.example.com`

---

## O

### OSI (Open Systems Interconnection)

**Definición:** Modelo de referencia de 7 capas para redes.  
**Contexto:** Físico, Enlace, Red, Transporte, Sesión, Presentación, Aplicación.  
**Ejemplo:** TCP está en capa 4, IP en capa 3, Ethernet en capa 2

---

## P

### Packet

**Definición:** Unidad de datos de la capa 3 (Red).  
**Contexto:** Contiene header IP y datos (segmento TCP/UDP).  
**Ejemplo:** Un paquete IP viaja de origen a destino

### Port

**Definición:** Número que identifica un servicio/aplicación.  
**Contexto:** 0-65535, well-known ports: 0-1023.  
**Ejemplo:** HTTP=80, HTTPS=443, SSH=22, FTP=21

### Protocol

**Definición:** Conjunto de reglas para comunicación.  
**Contexto:** Define formato, timing, acciones ante errores.  
**Ejemplo:** TCP, UDP, HTTP, DNS son protocolos

### PTR (Pointer Record)

**Definición:** Registro DNS para resolución inversa (IP → nombre).  
**Contexto:** Usa zona in-addr.arpa.  
**Ejemplo:** 1.1.168.192.in-addr.arpa → router.local

---

## R

### Router

**Definición:** Dispositivo que enruta paquetes entre redes.  
**Contexto:** Opera en capa 3, usa tablas de enrutamiento.  
**Ejemplo:** Tu router doméstico conecta tu LAN con Internet

### RST (Reset)

**Definición:** Flag TCP que termina abruptamente una conexión.  
**Contexto:** Indica error o rechazo de conexión.  
**Ejemplo:** Puerto cerrado responde con RST

---

## S

### Segment

**Definición:** Unidad de datos de la capa 4 (Transporte).  
**Contexto:** Header TCP/UDP + datos de aplicación.  
**Ejemplo:** Un segmento TCP contiene parte de una conexión HTTP

### SMTP (Simple Mail Transfer Protocol)

**Definición:** Protocolo para envío de correo electrónico.  
**Contexto:** Puerto 25 (o 587 para submission).  
**Ejemplo:** Tu cliente de correo usa SMTP para enviar

### SSH (Secure Shell)

**Definición:** Protocolo seguro para acceso remoto.  
**Contexto:** Puerto 22, cifrado, reemplaza Telnet.  
**Ejemplo:** `ssh user@192.168.1.1`

### Subnet

**Definición:** División de una red en redes más pequeñas.  
**Contexto:** Optimiza uso de IPs y segmenta tráfico.  
**Ejemplo:** 192.168.1.0/24 puede dividirse en dos /25

### SYN (Synchronize)

**Definición:** Flag TCP que inicia una conexión.  
**Contexto:** Primer paso del Three-Way Handshake.  
**Ejemplo:** `TCP: [SYN] Seq=0`

---

## T

### TCP (Transmission Control Protocol)

**Definición:** Protocolo de transporte orientado a conexión.  
**Contexto:** Garantiza entrega ordenada y sin errores.  
**Ejemplo:** HTTP, SSH, FTP usan TCP

### Telnet

**Definición:** Protocolo de acceso remoto en texto plano.  
**Contexto:** Puerto 23, inseguro (usar SSH en su lugar).  
**Ejemplo:** `telnet 192.168.1.1 23`

### Three-Way Handshake

**Definición:** Proceso de 3 pasos para establecer conexión TCP.  
**Contexto:** SYN → SYN-ACK → ACK.  
**Ejemplo:** Necesario antes de enviar datos HTTP

### TTL (Time To Live)

**Definición:** Contador que limita la vida de un paquete.  
**Contexto:** Decrementa en cada router, evita loops infinitos.  
**Ejemplo:** TTL=64 inicial en Linux

### TXT Record

**Definición:** Registro DNS que contiene texto arbitrario.  
**Contexto:** Usado para SPF, DKIM, verificaciones.  
**Ejemplo:** `example.com TXT "v=spf1 include:..."`

---

## U

### UDP (User Datagram Protocol)

**Definición:** Protocolo de transporte sin conexión.  
**Contexto:** Rápido pero no garantiza entrega.  
**Ejemplo:** DNS, DHCP, streaming usan UDP

### Unicast

**Definición:** Transmisión de uno a uno.  
**Contexto:** La mayoría del tráfico normal es unicast.  
**Ejemplo:** Tu conexión a un servidor web es unicast

---

## V

### VLAN (Virtual LAN)

**Definición:** Red lógica independiente dentro de una red física.  
**Contexto:** Segmenta tráfico sin hardware adicional.  
**Ejemplo:** VLAN 10 para empleados, VLAN 20 para invitados

### VPN (Virtual Private Network)

**Definición:** Túnel cifrado sobre una red pública.  
**Contexto:** Extiende red privada sobre Internet.  
**Ejemplo:** Conectar a la red de la oficina desde casa

---

## W

### WAN (Wide Area Network)

**Definición:** Red de área amplia.  
**Contexto:** Conecta LANs distantes, Internet es una WAN.  
**Ejemplo:** La red que conecta oficinas en diferentes ciudades

### Well-Known Ports

**Definición:** Puertos 0-1023 reservados para servicios estándar.  
**Contexto:** Requieren privilegios de root para escuchar.  
**Ejemplo:** 22 (SSH), 80 (HTTP), 443 (HTTPS)

---

## Referencia Rápida de Puertos

| Puerto | Protocolo | Servicio |
| ------ | --------- | -------- |
| 20-21  | TCP       | FTP      |
| 22     | TCP       | SSH      |
| 23     | TCP       | Telnet   |
| 25     | TCP       | SMTP     |
| 53     | UDP/TCP   | DNS      |
| 67-68  | UDP       | DHCP     |
| 80     | TCP       | HTTP     |
| 110    | TCP       | POP3     |
| 143    | TCP       | IMAP     |
| 443    | TCP       | HTTPS    |
| 445    | TCP       | SMB      |
| 3306   | TCP       | MySQL    |
| 3389   | TCP       | RDP      |

---

<p align="center">
  <a href="../4-recursos/03-herramientas.md">← Herramientas</a> |
  <a href="../README.md">Volver al Índice →</a>
</p>
