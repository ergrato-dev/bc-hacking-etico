# 📖 Glosario - Nmap y escaneo

## Términos de escaneo de puertos

---

## -

### -A (agresivo)

Opción de nmap que combina detección de versiones, SO, scripts por defecto y traceroute.

### -oA

Opción que guarda la salida en los tres formatos: normal, XML y grepeable.

### -Pn

Opción que salta el descubrimiento de host y escanea aunque no responda a ping.

### -sC

Ejecuta los scripts NSE de la categoría por defecto.

### -sS (SYN scan)

Escaneo semiabierto: envía SYN y no completa el handshake. Rápido; requiere root.

### -sT (connect scan)

Escaneo que completa el handshake usando la pila del sistema. No requiere root; muy visible.

### -sU (UDP scan)

Escaneo de puertos UDP; lento y ambiguo, pero necesario para DNS, SNMP, etc.

### -sV

Detección de la versión de cada servicio abierto.

---

## C

### closed

Estado de un puerto que responde pero no tiene servicio escuchando.

---

## F

### filtered

Estado de un puerto que un firewall bloquea; nmap no sabe si está abierto.

### Fingerprinting

Identificar un servicio o SO por los detalles de sus respuestas.

---

## M

### masscan

Escáner de puertos masivo y muy rápido.

---

## N

### NSE (Nmap Scripting Engine)

Motor de scripts en Lua de nmap para enumeración, detección y explotación.

---

## O

### open

Estado de un puerto con un servicio aceptando conexiones.

---

## P

### Plantilla de timing (-T0..-T5)

Ajuste de velocidad vs sigilo del escaneo.

### Puerto

Número (0-65535) donde un servicio escucha conexiones.

---

## S

### searchsploit

Herramienta que busca exploits en la base local de Exploit-DB.

---

## T

### Three-way handshake

Intercambio SYN, SYN/ACK, ACK que abre una conexión TCP.

---

## V

### vuln (categoría NSE)

Scripts que detectan vulnerabilidades conocidas en los servicios.

---

<p align="center"><em>Glosario de la semana</em></p>
