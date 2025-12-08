# 🌐 Ejercicio 04: DNS en Acción

## Objetivo

Entender el funcionamiento de DNS a través de ejercicios prácticos de resolución y enumeración.

> **WHY:** DNS es uno de los primeros objetivos en reconocimiento.  
> **WHAT FOR:** Descubrir subdominios, mapear infraestructura, encontrar servidores.  
> **IMPACT:** Información crítica para planificar el ataque.

---

## 📚 Recordatorio: Tipos de Registros DNS

| Tipo  | Función             | Ejemplo                           |
| ----- | ------------------- | --------------------------------- |
| A     | IPv4                | example.com → 93.184.216.34       |
| AAAA  | IPv6                | example.com → 2606:2800:220:1:... |
| CNAME | Alias               | www → example.com                 |
| MX    | Servidor de correo  | mail.example.com                  |
| NS    | Servidor de nombres | ns1.example.com                   |
| TXT   | Texto/verificación  | SPF, DKIM, verificaciones         |
| SOA   | Autoridad de zona   | Info del dominio                  |
| PTR   | Reverso (IP→nombre) | 34.216.184.93 → example.com       |

---

## 🔍 Ejercicio 1: Resolución Básica

### Usando dig

```bash
# WHY: Consultar diferentes tipos de registros DNS
# WHAT FOR: Obtener información sobre la infraestructura
# IMPACT: Mapeo inicial del objetivo

# Registro A (IPv4)
dig google.com A

# Solo la respuesta
dig +short google.com

# Registro AAAA (IPv6)
dig google.com AAAA

# Registros MX (servidores de correo)
dig google.com MX

# Registros NS (nameservers)
dig google.com NS

# Registros TXT (verificaciones, SPF)
dig google.com TXT

# Todos los registros disponibles
dig google.com ANY
```

### Usando nslookup

```bash
# Consulta simple
nslookup google.com

# Especificar tipo de registro
nslookup -type=mx google.com
nslookup -type=ns google.com
nslookup -type=txt google.com

# Usar servidor DNS específico
nslookup google.com 8.8.8.8
```

### Usando host

```bash
# Consulta simple
host google.com

# Tipo específico
host -t mx google.com
host -t ns google.com

# Consulta reversa
host 8.8.8.8
```

---

## 🔄 Ejercicio 2: Resolución Reversa

Obtener el nombre de dominio a partir de una IP.

```bash
# WHY: Identificar qué dominio está en una IP
# WHAT FOR: Mapeo de infraestructura, identificar hosts
# IMPACT: Descubrir servicios ocultos

# Con dig
dig -x 8.8.8.8
dig -x 142.250.185.78

# Con host
host 8.8.8.8

# Con nslookup
nslookup 8.8.8.8
```

**Ejemplo de salida:**

```
$ dig -x 8.8.8.8 +short
dns.google.
```

---

## 📡 Ejercicio 3: Consultar Servidores DNS Específicos

```bash
# WHY: Los servidores DNS pueden dar respuestas diferentes
# WHAT FOR: Comparar información, verificar propagación
# IMPACT: Encontrar inconsistencias o información adicional

# Consultar a diferentes DNS
dig @8.8.8.8 example.com       # Google DNS
dig @1.1.1.1 example.com       # Cloudflare DNS
dig @9.9.9.9 example.com       # Quad9 DNS

# Consultar al servidor autoritativo del dominio
dig NS example.com +short      # Primero obtener NS
dig @a.iana-servers.net example.com    # Luego consultar al NS
```

---

## 🔐 Ejercicio 4: Transferencia de Zona (AXFR)

La transferencia de zona expone TODOS los registros de un dominio. Normalmente está restringida, pero servidores mal configurados la permiten.

```bash
# WHY: Obtener todos los registros DNS de un dominio de golpe
# WHAT FOR: Descubrir subdominios, hosts internos, etc.
# IMPACT: Información masiva si está mal configurado

# Sintaxis
dig axfr @nameserver dominio.com

# Ejemplo con servidor de prueba vulnerable
dig axfr @nsztm1.digi.ninja zonetransfer.me

# Con host
host -l zonetransfer.me nsztm1.digi.ninja
```

**Si funciona, verás algo como:**

```
zonetransfer.me.    7200    IN    SOA    ...
zonetransfer.me.    7200    IN    NS     nsztm1.digi.ninja.
zonetransfer.me.    7200    IN    A      5.196.105.14
www.zonetransfer.me. 7200   IN    A      5.196.105.14
ftp.zonetransfer.me. 7200   IN    A      5.196.105.14
mail.zonetransfer.me. 7200  IN    A      5.196.105.14
admin.zonetransfer.me. 7200 IN    A      5.196.105.14
...
```

**En la mayoría de casos verás:**

```
; Transfer failed.
```

---

## 🎯 Ejercicio 5: Enumeración de Subdominios

### Método 1: Fuerza Bruta con Wordlist

```bash
# WHY: Descubrir subdominios que no están listados públicamente
# WHAT FOR: Encontrar paneles de admin, APIs, staging, etc.
# IMPACT: Ampliar la superficie de ataque

# Usando un bucle simple
for sub in www mail ftp admin blog api dev staging test; do
    result=$(dig +short $sub.google.com)
    if [ -n "$result" ]; then
        echo "$sub.google.com: $result"
    fi
done
```

### Método 2: Usando dnsrecon

```bash
# Instalación si no está
sudo apt install dnsrecon -y

# Enumeración básica
dnsrecon -d example.com

# Con diccionario
dnsrecon -d example.com -t brt -D /usr/share/seclists/Discovery/DNS/subdomains-top1million-5000.txt
```

### Método 3: Usando dnsenum

```bash
# Instalación si no está
sudo apt install dnsenum -y

# Enumeración
dnsenum example.com

# Con más opciones
dnsenum --dnsserver 8.8.8.8 --enum example.com
```

### Método 4: Usando fierce (ya en Kali)

```bash
# Enumeración básica
fierce --domain example.com

# Con wordlist específica
fierce --domain example.com --subdomain-file /path/to/wordlist.txt
```

---

## 📊 Ejercicio 6: Análisis de Registros TXT

Los registros TXT contienen información valiosa:

```bash
# WHY: TXT puede revelar configuraciones de seguridad
# WHAT FOR: Identificar servicios, verificar configuraciones
# IMPACT: Información sobre email security, servicios usados

# Ver registros TXT
dig google.com TXT
dig +short google.com TXT

# Registros comunes que encontrarás:
# SPF - Servidores autorizados para enviar correo
# DKIM - Firma digital para correos
# DMARC - Política de autenticación de correo
# Verificaciones de Google, Microsoft, etc.
```

**Ejemplo de SPF:**

```
"v=spf1 include:_spf.google.com ~all"
```

---

## 🖥️ Ejercicio 7: Capturar DNS con Wireshark

```bash
# Terminal 1: Iniciar Wireshark
wireshark -i eth0 -f "port 53" &

# Terminal 2: Generar consultas DNS
dig google.com
dig facebook.com MX
dig twitter.com NS
```

### Analizar en Wireshark

1. **Filtro:** `dns`
2. **Observar:**
   - Transaction ID (mismo en query y response)
   - Tipo de query (A, MX, NS, etc.)
   - Flags (recursion desired, etc.)
   - Respuestas recibidas

---

## 🛠️ Ejercicio 8: Modificar Resolución DNS Local

### Archivo /etc/hosts

```bash
# WHY: Forzar resolución de nombres a IPs específicas
# WHAT FOR: Testing, desarrollo, bypass de DNS
# IMPACT: Control total sobre resolución local

# Ver contenido actual
cat /etc/hosts

# Agregar entrada temporal
sudo nano /etc/hosts

# Agregar línea:
192.168.56.20   vulnerable.local

# Guardar y probar
ping vulnerable.local
curl http://vulnerable.local
```

### Archivo /etc/resolv.conf

```bash
# Ver servidores DNS configurados
cat /etc/resolv.conf

# Ejemplo de contenido:
# nameserver 192.168.1.1
# nameserver 8.8.8.8
```

---

## 📋 Ejercicio 9: Script de Enumeración DNS

Crea un script simple de reconocimiento DNS:

```bash
#!/bin/bash
#====================================
# Bootcamp Hacking Ético - Semana 02
# Script: Enumeración DNS básica
#
# WHY: Automatizar la recolección de info DNS
# WHAT FOR: Reconocimiento inicial de un dominio
# IMPACT: Información estructurada del objetivo
#
# ⚠️ ADVERTENCIA: Solo para uso educativo
# en entornos autorizados y controlados.
#====================================

if [ -z "$1" ]; then
    echo "Uso: $0 <dominio>"
    exit 1
fi

DOMAIN=$1
echo "========================================"
echo "  DNS Recon para: $DOMAIN"
echo "========================================"

echo ""
echo "[+] Registros A (IPv4):"
dig +short $DOMAIN A

echo ""
echo "[+] Registros AAAA (IPv6):"
dig +short $DOMAIN AAAA

echo ""
echo "[+] Registros MX (Correo):"
dig +short $DOMAIN MX

echo ""
echo "[+] Registros NS (Nameservers):"
dig +short $DOMAIN NS

echo ""
echo "[+] Registros TXT:"
dig +short $DOMAIN TXT

echo ""
echo "[+] Subdominios comunes:"
for sub in www mail ftp admin blog api dev staging test vpn remote; do
    result=$(dig +short $sub.$DOMAIN 2>/dev/null)
    if [ -n "$result" ]; then
        echo "    $sub.$DOMAIN: $result"
    fi
done

echo ""
echo "[+] Intentando transferencia de zona..."
for ns in $(dig +short $DOMAIN NS); do
    echo "    Probando $ns..."
    dig axfr @$ns $DOMAIN 2>/dev/null | head -5
done

echo ""
echo "========================================"
echo "  Recon completado"
echo "========================================"
```

### Guardar y Ejecutar

```bash
# Guardar como dns-recon.sh
chmod +x dns-recon.sh

# Ejecutar
./dns-recon.sh google.com
./dns-recon.sh zonetransfer.me
```

---

## 🎯 Resumen de Comandos DNS

```bash
# RESOLUCIÓN BÁSICA
dig dominio.com                    # Query completo
dig +short dominio.com             # Solo respuesta
dig dominio.com MX                 # Tipo específico
dig @8.8.8.8 dominio.com           # Servidor específico

# RESOLUCIÓN REVERSA
dig -x IP_ADDRESS
host IP_ADDRESS

# TRANSFERENCIA DE ZONA
dig axfr @nameserver dominio.com

# HERRAMIENTAS
dnsrecon -d dominio.com
dnsenum dominio.com
fierce --domain dominio.com

# ARCHIVOS LOCALES
/etc/hosts                         # Resolución local
/etc/resolv.conf                   # Servidores DNS
```

---

## 🎯 Checklist de Completado

- [ ] Resolver registros A, AAAA, MX, NS, TXT con dig
- [ ] Realizar resolución reversa
- [ ] Intentar transferencia de zona (AXFR)
- [ ] Enumerar subdominios básicos
- [ ] Capturar tráfico DNS con Wireshark
- [ ] Modificar /etc/hosts para resolución local
- [ ] Crear y ejecutar script de recon DNS

---

<p align="center">
  <a href="03-analisis-trafico.md">← Anterior</a> |
  <a href="../3-proyecto/proyecto-analisis-red.md">Siguiente: Proyecto →</a>
</p>
