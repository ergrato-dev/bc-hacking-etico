# 🦈 Ejercicio 02: Wireshark Básico

## Objetivo

Aprender a usar Wireshark para capturar y analizar tráfico de red.

> **WHY:** Wireshark es LA herramienta de análisis de protocolos.  
> **WHAT FOR:** Inspeccionar tráfico, encontrar credenciales, entender comunicaciones.  
> **IMPACT:** Capacidad de ver "lo que pasa en el cable".

---

## 📦 Instalación y Configuración

### Verificar Instalación

```bash
# WHY: Confirmar que Wireshark está disponible
# WHAT FOR: Preparar el entorno de práctica
# IMPACT: Listo para capturar tráfico

# En Kali, ya viene instalado
which wireshark
wireshark --version

# Si no está instalado:
sudo apt update
sudo apt install wireshark -y
```

### Permisos para Captura

```bash
# Para capturar sin sudo:
sudo usermod -aG wireshark $USER

# Aplicar cambios (cerrar sesión y volver a entrar)
# O temporalmente:
newgrp wireshark
```

---

## 🚀 Iniciar Wireshark

### Desde Terminal

```bash
# Iniciar Wireshark
wireshark &

# Iniciar capturando directamente
wireshark -i eth0 &

# Abrir archivo de captura
wireshark captura.pcap &
```

### Desde Menú

```
Aplicaciones > Sniffing & Spoofing > Wireshark
```

---

## 🖥️ Interfaz de Wireshark

```
┌─────────────────────────────────────────────────────────────────┐
│  Archivo  Editar  Ver  Ir  Captura  Analizar  Estadísticas      │
├─────────────────────────────────────────────────────────────────┤
│  [🔵 Inicio] [⏹ Detener] [🔄 Reiniciar] [Filtro de visualización]│
├─────────────────────────────────────────────────────────────────┤
│                                                                 │
│  LISTA DE PAQUETES (Panel superior)                             │
│  ┌──────┬────────────────┬────────────────┬──────────┬─────────┐│
│  │ No.  │ Time           │ Source         │ Dest     │Protocol ││
│  ├──────┼────────────────┼────────────────┼──────────┼─────────┤│
│  │ 1    │ 0.000000       │ 192.168.56.10  │ 192...   │ TCP     ││
│  │ 2    │ 0.000234       │ 192.168.56.1   │ 192...   │ TCP     ││
│  └──────┴────────────────┴────────────────┴──────────┴─────────┘│
│                                                                 │
├─────────────────────────────────────────────────────────────────┤
│  DETALLES DEL PAQUETE (Panel medio)                             │
│  ▶ Frame 1: 74 bytes on wire                                    │
│  ▶ Ethernet II, Src: ..., Dst: ...                              │
│  ▶ Internet Protocol Version 4, Src: ..., Dst: ...              │
│  ▶ Transmission Control Protocol, Src Port: ..., Dst Port: ...  │
│                                                                 │
├─────────────────────────────────────────────────────────────────┤
│  BYTES EN HEXADECIMAL (Panel inferior)                          │
│  0000   08 00 27 12 34 56 08 00 27 65 43 21 08 00 45 00   │
│  0010   00 3c 1c 46 40 00 40 06 a6 ec c0 a8 38 0a c0 a8   │
│                                                                 │
└─────────────────────────────────────────────────────────────────┘
```

### Paneles Principales

| Panel                 | Contenido                           | Uso                |
| --------------------- | ----------------------------------- | ------------------ |
| **Lista de paquetes** | Todos los paquetes capturados       | Vista general      |
| **Detalles**          | Estructura del paquete seleccionado | Análisis por capas |
| **Bytes**             | Datos en hexadecimal y ASCII        | Ver contenido raw  |

---

## 🎬 Primera Captura

### Paso 1: Seleccionar Interfaz

1. Al abrir Wireshark, verás las interfaces disponibles
2. Selecciona la interfaz con actividad (gráfico en movimiento)
3. Para nuestro lab: `eth1` (Host-Only) o `eth0` (NAT)

### Paso 2: Iniciar Captura

```
Doble clic en la interfaz
O: Captura > Iniciar
O: Ctrl + E
```

### Paso 3: Generar Tráfico

En otra terminal, genera algo de tráfico:

```bash
# Ping
ping -c 4 192.168.56.1

# Consulta DNS
dig google.com

# HTTP
curl http://example.com
```

### Paso 4: Detener Captura

```
Captura > Detener
O: Ctrl + E
O: Clic en botón rojo de Stop
```

### Paso 5: Guardar Captura

```
Archivo > Guardar como
Nombre: mi-primera-captura.pcap
```

---

## 🔍 Filtros de Visualización

Los filtros son **esenciales** para encontrar lo que buscas en grandes capturas.

### Sintaxis Básica

```
protocolo.campo operador valor
```

### Filtros por Protocolo

| Filtro | Descripción               |
| ------ | ------------------------- |
| `tcp`  | Solo paquetes TCP         |
| `udp`  | Solo paquetes UDP         |
| `icmp` | Solo paquetes ICMP (ping) |
| `http` | Solo tráfico HTTP         |
| `dns`  | Solo consultas DNS        |
| `arp`  | Solo paquetes ARP         |
| `ssh`  | Solo tráfico SSH          |
| `ftp`  | Solo tráfico FTP          |
| `smtp` | Solo correo saliente      |
| `tls`  | Solo tráfico TLS/SSL      |

### Filtros por IP

| Filtro                      | Descripción                |
| --------------------------- | -------------------------- |
| `ip.addr == 192.168.1.1`    | Origen O destino es esa IP |
| `ip.src == 192.168.1.1`     | Origen es esa IP           |
| `ip.dst == 192.168.1.1`     | Destino es esa IP          |
| `ip.addr == 192.168.1.0/24` | Toda la subred             |

### Filtros por Puerto

| Filtro               | Descripción                      |
| -------------------- | -------------------------------- |
| `tcp.port == 80`     | Puerto TCP 80 (origen o destino) |
| `tcp.srcport == 443` | Puerto origen 443                |
| `tcp.dstport == 22`  | Puerto destino 22                |
| `udp.port == 53`     | Puerto UDP 53 (DNS)              |

### Filtros Combinados

| Filtro                                     | Descripción             |
| ------------------------------------------ | ----------------------- |
| `ip.addr == 192.168.1.1 and tcp`           | IP específica Y TCP     |
| `http or dns`                              | HTTP O DNS              |
| `tcp.port == 80 and ip.src == 192.168.1.1` | Combinación             |
| `!(arp or icmp)`                           | Todo excepto ARP e ICMP |
| `http.request`                             | Solo peticiones HTTP    |
| `http.response`                            | Solo respuestas HTTP    |

### Filtros Útiles para Hacking

```
# Credenciales en texto plano
http.authbasic
ftp.request.command == "PASS"
smtp.req.parameter contains "@"

# Buscar texto específico
frame contains "password"
http contains "login"

# Errores y problemas
tcp.analysis.flags
http.response.code >= 400

# Conexiones específicas
tcp.flags.syn == 1 and tcp.flags.ack == 0    # Solo SYN
tcp.flags.reset == 1                          # Conexiones rechazadas
```

---

## 🎨 Colorear Paquetes

Wireshark colorea automáticamente según el protocolo:

| Color       | Protocolo/Estado |
| ----------- | ---------------- |
| Verde claro | HTTP             |
| Azul claro  | TCP              |
| Azul oscuro | UDP              |
| Negro       | Errores TCP      |
| Rojo        | Errores          |
| Amarillo    | SMB/CIFS         |

Puedes personalizar: `Vista > Reglas de coloreado`

---

## 📊 Funciones Útiles

### Seguir Stream

Para ver una conversación completa:

1. Clic derecho en un paquete
2. **Seguir > TCP Stream** (o UDP/HTTP)
3. Verás toda la conversación en texto

```
Muy útil para:
• Ver credenciales en texto plano
• Reconstruir archivos transferidos
• Entender el flujo de la aplicación
```

### Estadísticas

```
Estadísticas > Conversaciones    # Ver quién habla con quién
Estadísticas > Endpoints         # Lista de IPs/MACs
Estadísticas > Jerarquía de protocolos    # Distribución de tráfico
Estadísticas > Gráfico de E/S    # Tráfico en el tiempo
```

### Exportar Objetos

```
Archivo > Exportar objetos > HTTP
```

Esto extrae archivos transferidos (imágenes, HTML, etc.)

---

## 🎯 Ejercicios Prácticos

### Ejercicio 1: Capturar ICMP

```bash
# Terminal 1: Iniciar captura en Wireshark
# Filtro: icmp

# Terminal 2: Generar ping
ping -c 5 192.168.56.1
```

**Analizar:**

- ¿Cuántos paquetes Echo Request?
- ¿Cuántos Echo Reply?
- ¿Cuál es el TTL?

---

### Ejercicio 2: Capturar DNS

```bash
# Terminal 1: Wireshark con filtro: dns

# Terminal 2: Consultas DNS
dig google.com
dig facebook.com
nslookup twitter.com
```

**Analizar:**

- ¿Qué tipo de queries se envían?
- ¿Qué IPs devuelve cada dominio?
- ¿A qué servidor DNS se consulta?

---

### Ejercicio 3: Capturar HTTP

```bash
# Terminal 1: Wireshark con filtro: http

# Terminal 2: Peticiones HTTP
curl http://example.com
curl http://httpbin.org/get
```

**Analizar:**

- ¿Qué método HTTP se usa?
- ¿Qué User-Agent envía curl?
- ¿Cuál es el código de respuesta?

---

### Ejercicio 4: Seguir TCP Stream

1. Captura tráfico HTTP
2. Clic derecho en cualquier paquete HTTP
3. Seguir > TCP Stream
4. Observa la conversación cliente-servidor

---

### Ejercicio 5: Captura con tcpdump, Análisis con Wireshark

```bash
# Capturar con tcpdump
sudo tcpdump -i eth0 -w captura-tcpdump.pcap -c 100

# Generar tráfico mientras captura
ping -c 5 google.com
curl http://example.com

# Abrir en Wireshark
wireshark captura-tcpdump.pcap &
```

---

## 🔒 Consideraciones de Seguridad

```
┌─────────────────────────────────────────────────────────────────┐
│  ⚠️ ADVERTENCIA LEGAL                                          │
├─────────────────────────────────────────────────────────────────┤
│                                                                 │
│  Capturar tráfico de red puede ser ILEGAL si:                   │
│                                                                 │
│  ❌ No tienes autorización para hacerlo                         │
│  ❌ Capturas tráfico de otros usuarios sin consentimiento       │
│  ❌ Accedes a redes que no te pertenecen                        │
│                                                                 │
│  ✅ Solo captura en TU laboratorio                              │
│  ✅ Solo en redes donde tengas permiso explícito                │
│                                                                 │
└─────────────────────────────────────────────────────────────────┘
```

---

## 📋 Atajos de Teclado

| Atajo            | Acción                  |
| ---------------- | ----------------------- |
| Ctrl + E         | Iniciar/Detener captura |
| Ctrl + F         | Buscar paquete          |
| Ctrl + G         | Ir a paquete número     |
| Ctrl + Shift + O | Exportar objetos        |
| /                | Aplicar filtro rápido   |

---

## 🎯 Checklist de Completado

- [ ] Iniciar captura en interfaz correcta
- [ ] Aplicar filtros de visualización
- [ ] Capturar y analizar ICMP
- [ ] Capturar y analizar DNS
- [ ] Capturar y analizar HTTP
- [ ] Usar "Seguir TCP Stream"
- [ ] Guardar captura como .pcap

---

<p align="center">
  <a href="01-comandos-red.md">← Anterior</a> |
  <a href="03-analisis-trafico.md">Siguiente: Análisis de Tráfico →</a>
</p>
