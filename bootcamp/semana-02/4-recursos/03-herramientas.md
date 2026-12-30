# 🛠️ Herramientas - Semana 02

## Herramientas de Análisis de Red

### 📊 Wireshark

**Descripción:** Analizador de protocolos de red con interfaz gráfica.

| Información          | Detalle                                               |
| -------------------- | ----------------------------------------------------- |
| **Sitio Oficial**    | [wireshark.org](https://www.wireshark.org/)           |
| **Documentación**    | [docs.wireshark.org](https://www.wireshark.org/docs/) |
| **Instalación Kali** | Pre-instalado                                         |
| **Alternativas**     | tshark (CLI), tcpdump                                 |

**Instalación:**

```bash
# Ya incluido en Kali Linux
# En otras distribuciones:
sudo apt install wireshark
```

**Uso Básico:**

```bash
# Iniciar interfaz gráfica
wireshark

# Capturar en interfaz específica
wireshark -i eth0

# Guardar captura
wireshark -i eth0 -w captura.pcapng
```

---

### 🔍 Nmap

**Descripción:** Escáner de red y auditoría de seguridad.

| Información          | Detalle                                 |
| -------------------- | --------------------------------------- |
| **Sitio Oficial**    | [nmap.org](https://nmap.org/)           |
| **Documentación**    | [nmap.org/book](https://nmap.org/book/) |
| **Instalación Kali** | Pre-instalado                           |
| **GUI**              | Zenmap                                  |

**Instalación:**

```bash
# Ya incluido en Kali Linux
# En otras distribuciones:
sudo apt install nmap
```

**Uso Básico:**

```bash
# Descubrimiento de hosts
nmap -sn 192.168.1.0/24

# Escaneo de puertos
nmap -sT 192.168.1.1

# Detección de servicios
nmap -sV 192.168.1.1

# Escaneo completo
nmap -A 192.168.1.1
```

---

### 🦈 tcpdump

**Descripción:** Capturador de paquetes en línea de comandos.

| Información          | Detalle                       |
| -------------------- | ----------------------------- |
| **Documentación**    | `man tcpdump`                 |
| **Instalación Kali** | Pre-instalado                 |
| **Ventaja**          | Ligero, ideal para servidores |

**Uso Básico:**

```bash
# Capturar todo en una interfaz
sudo tcpdump -i eth0

# Guardar a archivo
sudo tcpdump -i eth0 -w captura.pcap

# Filtrar por host
sudo tcpdump -i eth0 host 192.168.1.1

# Filtrar por puerto
sudo tcpdump -i eth0 port 80
```

---

### 🔌 Netcat (nc)

**Descripción:** "Navaja suiza" de redes - cliente/servidor TCP/UDP.

| Información          | Detalle                                  |
| -------------------- | ---------------------------------------- |
| **Instalación Kali** | Pre-instalado                            |
| **Variantes**        | netcat-traditional, netcat-openbsd, ncat |

**Uso Básico:**

```bash
# Cliente - conectar a puerto
nc 192.168.1.1 80

# Servidor - escuchar en puerto
nc -lvp 4444

# Transferir archivo
# Receptor: nc -lvp 4444 > archivo.txt
# Emisor: nc 192.168.1.1 4444 < archivo.txt

# Banner grabbing
echo "" | nc -v 192.168.1.1 22
```

---

### 📡 Herramientas DNS

#### dig

**Descripción:** Herramienta flexible de consultas DNS.

```bash
# Consulta básica
dig google.com

# Tipo específico
dig google.com MX

# Solo respuesta
dig +short google.com

# Transferencia de zona
dig axfr @ns1.example.com example.com
```

#### nslookup

**Descripción:** Consultas DNS interactivas.

```bash
# Consulta simple
nslookup google.com

# Servidor específico
nslookup google.com 8.8.8.8

# Tipo específico
nslookup -type=mx google.com
```

#### host

**Descripción:** Consultas DNS simples.

```bash
# Consulta básica
host google.com

# Reversa
host 8.8.8.8

# Tipo específico
host -t mx google.com
```

---

### 🌐 Herramientas de Enumeración DNS

#### dnsrecon

**Descripción:** Enumeración DNS automatizada.

| Información          | Detalle                                                                      |
| -------------------- | ---------------------------------------------------------------------------- |
| **Instalación Kali** | Pre-instalado                                                                |
| **Repositorio**      | [github.com/darkoperator/dnsrecon](https://github.com/darkoperator/dnsrecon) |

```bash
# Instalación
sudo apt install dnsrecon

# Uso básico
dnsrecon -d example.com

# Con wordlist
dnsrecon -d example.com -t brt -D /usr/share/seclists/Discovery/DNS/subdomains-top1million-5000.txt
```

#### dnsenum

**Descripción:** Script de enumeración DNS.

```bash
# Instalación
sudo apt install dnsenum

# Uso básico
dnsenum example.com

# Con opciones
dnsenum --dnsserver 8.8.8.8 --enum example.com
```

#### fierce

**Descripción:** Escáner de reconocimiento DNS.

```bash
# Uso básico
fierce --domain example.com
```

---

### 🔧 Comandos de Red del Sistema

#### ip

**Descripción:** Reemplazo moderno de ifconfig, route.

```bash
# Ver interfaces
ip addr show

# Ver rutas
ip route show

# Ver vecinos (ARP)
ip neigh show

# Habilitar interfaz
sudo ip link set eth0 up
```

#### ss

**Descripción:** Estadísticas de sockets (reemplazo de netstat).

```bash
# Conexiones TCP
ss -t

# Puertos en escucha
ss -ln

# Con procesos
ss -tlnp
```

---

### 📦 Paquetes Adicionales Útiles

```bash
# SecLists - Wordlists para pentesting
sudo apt install seclists

# Traceroute
sudo apt install traceroute

# MTR - Traceroute mejorado
sudo apt install mtr

# Arp-scan
sudo apt install arp-scan

# Whois
sudo apt install whois
```

---

## 📋 Resumen de Herramientas

| Herramienta | Función Principal        | Comando Ejemplo      |
| ----------- | ------------------------ | -------------------- |
| Wireshark   | Análisis de paquetes GUI | `wireshark -i eth0`  |
| tcpdump     | Captura de paquetes CLI  | `tcpdump -i eth0`    |
| nmap        | Escaneo de puertos/hosts | `nmap -sV target`    |
| netcat      | Cliente/servidor TCP/UDP | `nc -lvp 4444`       |
| dig         | Consultas DNS            | `dig +short domain`  |
| dnsrecon    | Enumeración DNS          | `dnsrecon -d domain` |
| ip          | Configuración de red     | `ip addr show`       |
| ss          | Estado de conexiones     | `ss -tlnp`           |

---

## 🔗 Enlaces de Descarga

| Herramienta | Link                                                                             |
| ----------- | -------------------------------------------------------------------------------- |
| Wireshark   | [wireshark.org/download](https://www.wireshark.org/download.html)                |
| Nmap        | [nmap.org/download](https://nmap.org/download.html)                              |
| Kali Linux  | [kali.org/get-kali](https://www.kali.org/get-kali/)                              |
| SecLists    | [github.com/danielmiessler/SecLists](https://github.com/danielmiessler/SecLists) |

---

<p align="center">
  <a href="02-videos.md">← Documentación</a> |
  <a href="../5-glosario/glosario-redes.md">Glosario →</a>
</p>
