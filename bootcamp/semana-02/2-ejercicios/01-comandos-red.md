# 🖥️ Ejercicio 01: Comandos de Red en Linux

## Objetivo

Dominar los comandos esenciales de red en Linux que usarás constantemente durante el pentesting.

> **WHY:** El terminal es la herramienta principal de un pentester.  
> **WHAT FOR:** Diagnosticar redes, obtener información y preparar ataques.  
> **IMPACT:** Eficiencia y velocidad en reconocimiento de redes.

---

## 📡 Comandos de Configuración de Red

### ip (Comando Moderno)

```bash
# WHY: Ver configuración de interfaces de red
# WHAT FOR: Identificar IPs, MACs y estado de interfaces
# IMPACT: Conocer nuestra posición en la red

# Ver todas las interfaces
ip addr
ip a                    # Forma abreviada

# Ver solo IPv4
ip -4 addr

# Ver una interfaz específica
ip addr show eth0

# Ver tabla de rutas
ip route
ip r                    # Forma abreviada

# Ver vecinos ARP
ip neigh
ip n                    # Forma abreviada
```

**Ejemplo de salida:**

```
2: eth0: <BROADCAST,MULTICAST,UP,LOWER_UP> mtu 1500
    link/ether 08:00:27:12:34:56 brd ff:ff:ff:ff:ff:ff
    inet 192.168.56.10/24 brd 192.168.56.255 scope global eth0
       valid_lft forever preferred_lft forever
```

---

### ifconfig (Comando Clásico)

```bash
# WHY: Alternativa clásica a 'ip' (deprecated pero aún útil)
# WHAT FOR: Compatibilidad con sistemas antiguos
# IMPACT: Mismo resultado que 'ip addr'

# Ver todas las interfaces
ifconfig

# Ver interfaz específica
ifconfig eth0

# Activar/desactivar interfaz
sudo ifconfig eth0 up
sudo ifconfig eth0 down
```

---

## 🌐 Comandos de Conectividad

### ping

```bash
# WHY: Verificar si un host está activo y responde
# WHAT FOR: Descubrimiento de hosts, medir latencia
# IMPACT: Primer paso en reconocimiento

# Ping básico (Ctrl+C para detener)
ping 192.168.56.1

# Ping con número limitado de paquetes
ping -c 4 192.168.56.1

# Ping con intervalo personalizado (0.2 segundos)
ping -i 0.2 192.168.56.1

# Ping sin resolver DNS (más rápido)
ping -n 192.168.56.1

# Ping con tamaño de paquete específico
ping -s 1000 192.168.56.1
```

**Interpretación:**

```
PING 192.168.56.1 (192.168.56.1) 56(84) bytes of data.
64 bytes from 192.168.56.1: icmp_seq=1 ttl=64 time=0.543 ms
64 bytes from 192.168.56.1: icmp_seq=2 ttl=64 time=0.321 ms

--- 192.168.56.1 ping statistics ---
2 packets transmitted, 2 received, 0% packet loss, time 1001ms
```

| Campo       | Significado                                   |
| ----------- | --------------------------------------------- |
| ttl=64      | Time To Live (Linux típico: 64, Windows: 128) |
| time        | Latencia en milisegundos                      |
| packet loss | Porcentaje de paquetes perdidos               |

---

### traceroute / tracepath

```bash
# WHY: Ver la ruta que toman los paquetes hasta el destino
# WHAT FOR: Identificar routers intermedios, detectar firewalls
# IMPACT: Mapear topología de red

# Traceroute básico
traceroute google.com

# Traceroute usando ICMP (como Windows)
sudo traceroute -I google.com

# Traceroute usando TCP (útil si ICMP está bloqueado)
sudo traceroute -T -p 80 google.com

# Alternativa más simple
tracepath google.com
```

**Ejemplo de salida:**

```
traceroute to google.com (142.250.185.78), 30 hops max
 1  192.168.1.1 (192.168.1.1)  1.234 ms
 2  10.0.0.1 (10.0.0.1)  5.678 ms
 3  * * *                              <- Firewall/filtrado
 4  72.14.215.85 (72.14.215.85)  15.432 ms
```

---

## 🔍 Comandos de Resolución DNS

### nslookup

```bash
# WHY: Consultar servidores DNS
# WHAT FOR: Resolver nombres a IPs y viceversa
# IMPACT: Reconocimiento de infraestructura

# Consulta simple
nslookup google.com

# Consulta a servidor DNS específico
nslookup google.com 8.8.8.8

# Consulta reversa (IP → nombre)
nslookup 8.8.8.8

# Modo interactivo
nslookup
> set type=mx
> google.com
> exit
```

---

### dig (Más potente)

```bash
# WHY: Herramienta avanzada de consultas DNS
# WHAT FOR: Obtener información detallada de DNS
# IMPACT: Enumeración de subdominios y registros

# Consulta básica
dig google.com

# Consulta tipo específico
dig google.com MX       # Servidores de correo
dig google.com NS       # Nameservers
dig google.com TXT      # Registros TXT
dig google.com ANY      # Todos los registros

# Consulta a servidor específico
dig @8.8.8.8 google.com

# Consulta reversa
dig -x 8.8.8.8

# Solo respuesta (sin extras)
dig +short google.com

# Transferencia de zona (si está permitida)
dig axfr @ns1.ejemplo.com ejemplo.com
```

**Ejemplo de salida simplificada:**

```
$ dig +short google.com
142.250.185.78

$ dig +short google.com MX
10 smtp.google.com.

$ dig +short google.com NS
ns1.google.com.
ns2.google.com.
```

---

### host

```bash
# WHY: Consultas DNS simples y rápidas
# WHAT FOR: Alternativa ligera a dig
# IMPACT: Resolución rápida

# Consulta simple
host google.com

# Consulta reversa
host 8.8.8.8

# Tipo específico
host -t mx google.com
host -t ns google.com
```

---

## 📊 Comandos de Estado de Conexiones

### ss (Moderno)

```bash
# WHY: Ver conexiones de red activas y puertos escuchando
# WHAT FOR: Identificar servicios, detectar conexiones sospechosas
# IMPACT: Análisis de actividad de red local

# Ver todas las conexiones
ss

# Conexiones TCP
ss -t

# Puertos TCP escuchando
ss -tln

# Puertos UDP escuchando
ss -uln

# Todos los puertos escuchando con PID
sudo ss -tulnp

# Conexiones establecidas
ss -t state established

# Filtrar por puerto
ss -tln sport = :22
ss -tln dport = :80
```

**Interpretación de flags:**

| Flag | Significado                      |
| ---- | -------------------------------- |
| -t   | TCP                              |
| -u   | UDP                              |
| -l   | Listening (escuchando)           |
| -n   | No resolver nombres (más rápido) |
| -p   | Mostrar proceso (requiere sudo)  |
| -a   | Todas las conexiones             |

---

### netstat (Clásico)

```bash
# WHY: Alternativa clásica a 'ss'
# WHAT FOR: Compatibilidad con sistemas antiguos
# IMPACT: Mismo resultado que 'ss'

# Puertos escuchando con PID
sudo netstat -tulnp

# Conexiones establecidas
netstat -an | grep ESTABLISHED

# Estadísticas de red
netstat -s

# Tabla de rutas
netstat -r
```

---

## 📦 Comandos de Captura y Análisis

### tcpdump

```bash
# WHY: Capturar tráfico de red desde terminal
# WHAT FOR: Análisis rápido sin GUI, scripting
# IMPACT: Sniffing y análisis de protocolos

# Capturar todo en una interfaz
sudo tcpdump -i eth0

# Capturar con más detalle
sudo tcpdump -i eth0 -v

# Capturar solo 10 paquetes
sudo tcpdump -i eth0 -c 10

# Capturar y guardar a archivo
sudo tcpdump -i eth0 -w captura.pcap

# Leer archivo de captura
tcpdump -r captura.pcap

# Filtrar por host
sudo tcpdump -i eth0 host 192.168.1.1

# Filtrar por puerto
sudo tcpdump -i eth0 port 80

# Filtrar por protocolo
sudo tcpdump -i eth0 icmp
sudo tcpdump -i eth0 tcp

# Combinaciones
sudo tcpdump -i eth0 'host 192.168.1.1 and port 80'
sudo tcpdump -i eth0 'src host 192.168.1.1'
sudo tcpdump -i eth0 'dst port 443'

# Ver contenido en ASCII
sudo tcpdump -i eth0 -A port 80

# Ver en hexadecimal
sudo tcpdump -i eth0 -X port 80
```

---

## 🔧 Otros Comandos Útiles

### arp

```bash
# WHY: Ver/manipular tabla ARP
# WHAT FOR: Identificar dispositivos en red local
# IMPACT: Reconocimiento de LAN

# Ver tabla ARP
arp -a

# Usando ip
ip neigh show
```

### curl / wget

```bash
# WHY: Hacer peticiones HTTP desde terminal
# WHAT FOR: Probar servicios web, descargar archivos
# IMPACT: Interacción con servicios web

# GET simple
curl http://ejemplo.com

# Ver headers
curl -I http://ejemplo.com

# Seguir redirecciones
curl -L http://ejemplo.com

# Enviar POST
curl -X POST -d "usuario=admin&pass=123" http://ejemplo.com/login

# Descargar archivo
wget http://ejemplo.com/archivo.zip
curl -O http://ejemplo.com/archivo.zip

# Ver IP pública
curl ifconfig.me
curl ipinfo.io
```

---

## 🎯 Ejercicios Prácticos

### Ejercicio 1: Información de tu Red

```bash
# Ejecuta estos comandos y documenta los resultados:
ip addr show
ip route show
cat /etc/resolv.conf
```

**Preguntas:**

1. ¿Cuál es tu IP en la red Host-Only?
2. ¿Cuál es tu gateway por defecto?
3. ¿Qué servidor DNS estás usando?

---

### Ejercicio 2: Conectividad

```bash
# Verifica conectividad a diferentes destinos:
ping -c 4 192.168.56.1      # Host
ping -c 4 8.8.8.8           # Internet
ping -c 4 google.com        # DNS + Internet
```

**Preguntas:**

1. ¿Qué TTL devuelve cada destino?
2. ¿Cuál tiene mayor latencia?

---

### Ejercicio 3: Resolución DNS

```bash
# Investiga un dominio:
dig ejemplo.com A
dig ejemplo.com MX
dig ejemplo.com NS
dig +short ejemplo.com
```

---

### Ejercicio 4: Puertos Locales

```bash
# Ver qué servicios están escuchando:
sudo ss -tulnp

# Identifica:
# - ¿Qué puertos están abiertos?
# - ¿Qué procesos los tienen abiertos?
```

---

### Ejercicio 5: Captura de Tráfico

```bash
# Captura tu propio ping:
# Terminal 1:
sudo tcpdump -i eth0 icmp -c 4

# Terminal 2:
ping -c 2 192.168.56.1

# Observa los paquetes ICMP request y reply
```

---

## 📋 Cheatsheet Rápido

```bash
# Configuración
ip addr                 # Ver IPs
ip route                # Ver rutas
ip neigh                # Ver ARP

# Conectividad
ping -c 4 <IP>          # Test conectividad
traceroute <IP>         # Ver ruta

# DNS
dig <dominio>           # Consulta DNS
dig +short <dominio>    # Solo IP
nslookup <dominio>      # Alternativa

# Conexiones
ss -tulnp               # Puertos escuchando
netstat -an             # Conexiones activas

# Captura
tcpdump -i eth0         # Capturar tráfico
tcpdump -w file.pcap    # Guardar captura

# HTTP
curl -I <URL>           # Ver headers
curl ifconfig.me        # Tu IP pública
```

---

## 🎯 Checklist de Completado

- [ ] Identificar IPs y máscaras con `ip addr`
- [ ] Ver rutas con `ip route`
- [ ] Hacer ping a diferentes destinos
- [ ] Resolver DNS con `dig` y `nslookup`
- [ ] Ver puertos abiertos con `ss -tulnp`
- [ ] Capturar paquetes con `tcpdump`

---

<p align="center">
  <a href="../1-teoria/04-direccionamiento-ip.md">← Teoría</a> |
  <a href="02-wireshark-basico.md">Siguiente: Wireshark Básico →</a>
</p>
