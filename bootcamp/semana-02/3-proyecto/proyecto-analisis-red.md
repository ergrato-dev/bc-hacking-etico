# 🎯 Proyecto Semana 02: Análisis de Red Completo

<!-- uso-ia:inicio -->
> [!IMPORTANT]
> **Declara el uso de IA.** Tu entrega incluye un archivo `USO-IA.md`, también si no usaste IA. Sin él
> no se evalúa. Copia la [plantilla](../../../docs/plantillas/USO-IA.md) y lee la [política de uso de IA](../../../docs/uso-de-ia.md).
<!-- uso-ia:fin -->

## Descripción

Realizar un análisis de red completo del laboratorio virtual, documentando la topología, servicios, y tráfico capturado.

> **WHY:** Aplicar todos los conceptos aprendidos en un escenario realista.  
> **WHAT FOR:** Desarrollar metodología de reconocimiento de red.  
> **IMPACT:** Primera experiencia práctica de análisis como pentester.

---

## 🎯 Objetivos

1. Mapear la red del laboratorio
2. Identificar hosts y servicios activos
3. Capturar y analizar tráfico de red
4. Documentar hallazgos profesionalmente

---

## 📋 Requisitos Previos

- [ ] VirtualBox instalado y funcionando
- [ ] Kali Linux configurado (192.168.56.10)
- [ ] Metasploitable 2 configurado (192.168.56.20)
- [ ] Ambas VMs en red Host-Only (vboxnet0)
- [ ] Conectividad verificada entre ambas

---

## 📁 Entregables

Crear la siguiente estructura de archivos:

```
proyecto-semana-02/
├── README.md                    # Resumen ejecutivo
├── 01-topologia-red.md          # Diagrama y descripción
├── 02-hosts-descubiertos.md     # Lista de hosts y MACs
├── 03-servicios-activos.md      # Puertos y servicios
├── 04-analisis-trafico.md       # Capturas Wireshark
├── 05-dns-recon.md              # Resolución DNS local
├── capturas/
│   ├── ping-sweep.pcapng        # Captura de descubrimiento
│   ├── port-scan.pcapng         # Captura de escaneo
│   ├── ftp-session.pcapng       # Captura FTP
│   └── http-traffic.pcapng      # Captura HTTP
└── scripts/
    └── network-recon.sh         # Script automatizado
```

---

## 🔬 Fase 1: Descubrimiento de Red

### Tarea 1.1: Identificar la Red

```bash
# WHY: Conocer nuestra posición en la red
# WHAT FOR: Determinar rango de IPs a escanear
# IMPACT: Define el alcance del análisis

# Obtener nuestra configuración
ip addr show eth1
ip route | grep eth1

# Documentar:
# - Nuestra IP: _______________
# - Máscara: _______________
# - Red: _______________
# - Gateway: _______________
```

### Tarea 1.2: Descubrimiento de Hosts

```bash
# WHY: Encontrar todos los hosts activos
# WHAT FOR: Crear inventario de objetivos
# IMPACT: Mapa completo de la red

# Iniciar captura en Wireshark ANTES
wireshark -i eth1 -w capturas/ping-sweep.pcapng &

# Ping sweep
for i in $(seq 1 254); do
    ping -c 1 -W 1 192.168.56.$i 2>/dev/null | grep "64 bytes" &
done
wait

# O usando nmap
nmap -sn 192.168.56.0/24

# Detener captura de Wireshark
```

### Tarea 1.3: Tabla ARP

```bash
# WHY: Obtener direcciones MAC de los hosts
# WHAT FOR: Identificar fabricantes de hardware
# IMPACT: Información adicional sobre dispositivos

# Ver tabla ARP
ip neigh show

# Documentar: IP | MAC | Fabricante
```

---

## 🔍 Fase 2: Enumeración de Servicios

### Tarea 2.1: Escaneo de Puertos

```bash
# WHY: Identificar servicios expuestos
# WHAT FOR: Conocer la superficie de ataque
# IMPACT: Lista de vectores potenciales

# Iniciar captura
wireshark -i eth1 -w capturas/port-scan.pcapng &

# Escaneo TCP completo
nmap -sT -sV 192.168.56.20 -oN servicios-tcp.txt

# Escaneo UDP (más lento)
sudo nmap -sU --top-ports 20 192.168.56.20 -oN servicios-udp.txt

# Detener captura
```

### Tarea 2.2: Documentar Servicios

Completar la siguiente tabla:

| Puerto | Protocolo | Servicio | Versión | Notas |
| ------ | --------- | -------- | ------- | ----- |
| 21     | TCP       | FTP      |         |       |
| 22     | TCP       | SSH      |         |       |
| 23     | TCP       | Telnet   |         |       |
| 25     | TCP       | SMTP     |         |       |
| 80     | TCP       | HTTP     |         |       |
| ...    | ...       | ...      | ...     | ...   |

---

## 📡 Fase 3: Análisis de Tráfico

### Tarea 3.1: Capturar Sesión FTP

```bash
# WHY: Demostrar inseguridad de protocolos en texto plano
# WHAT FOR: Capturar credenciales como prueba
# IMPACT: Evidencia de vulnerabilidad

# Iniciar captura
wireshark -i eth1 -w capturas/ftp-session.pcapng &

# Conectar a FTP
ftp 192.168.56.20
# Usuario: msfadmin
# Password: msfadmin
# Comandos: ls, pwd, quit

# Detener captura
```

**Análisis requerido:**

- Identificar credenciales en la captura
- Exportar TCP Stream como evidencia
- Captura de pantalla de las credenciales visibles

### Tarea 3.2: Capturar Tráfico HTTP

```bash
# WHY: Analizar comunicación web
# WHAT FOR: Identificar información del servidor
# IMPACT: Versiones y configuración expuesta

# Iniciar captura
wireshark -i eth1 -w capturas/http-traffic.pcapng &

# Generar tráfico HTTP
curl -v http://192.168.56.20/
curl http://192.168.56.20/mutillidae/
curl http://192.168.56.20/dvwa/

# Detener captura
```

**Análisis requerido:**

- Versión del servidor web
- Aplicaciones instaladas
- Headers de respuesta interesantes

### Tarea 3.3: Analizar Three-Way Handshake

En la captura de port-scan.pcapng:

1. Filtrar: `tcp.flags.syn == 1`
2. Identificar un handshake completo
3. Documentar los números de secuencia
4. Captura de pantalla del handshake

---

## 🌐 Fase 4: Reconocimiento DNS

### Tarea 4.1: Configuración DNS Local

```bash
# WHY: Simular resolución DNS en el lab
# WHAT FOR: Practicar técnicas DNS
# IMPACT: Entorno más realista

# Agregar entradas a /etc/hosts
sudo nano /etc/hosts

# Agregar:
192.168.56.20   metasploitable.local
192.168.56.20   www.metasploitable.local
192.168.56.20   ftp.metasploitable.local

# Verificar
ping metasploitable.local
curl http://metasploitable.local
```

### Tarea 4.2: Consultas DNS Externas

```bash
# WHY: Practicar reconocimiento DNS real
# WHAT FOR: Comparar con entorno de lab
# IMPACT: Habilidad transferible a auditorías reales

# Elegir un dominio público (ejemplo: tu universidad, empresa, etc.)
# ⚠️ Solo reconocimiento pasivo, no intrusivo

dig ejemplo.com A
dig ejemplo.com MX
dig ejemplo.com NS
dig ejemplo.com TXT

# Documentar hallazgos
```

---

## 📊 Fase 5: Documentación

### Tarea 5.1: Crear README.md

```markdown
# Proyecto Semana 02 - Análisis de Red

## Resumen Ejecutivo

[Descripción breve del análisis realizado]

## Alcance

- Red analizada: 192.168.56.0/24
- Período: [Fecha]
- Analista: [Tu nombre]

## Hallazgos Principales

1. [Hallazgo 1]
2. [Hallazgo 2]
3. [Hallazgo 3]

## Recomendaciones

1. [Recomendación 1]
2. [Recomendación 2]

## Metodología

[Breve descripción de herramientas y técnicas]
```

### Tarea 5.2: Diagrama de Topología

Crear un diagrama ASCII o usando herramientas:

```
┌─────────────────────────────────────────────────────────────────┐
│                     RED DEL LABORATORIO                         │
│                     192.168.56.0/24                             │
├─────────────────────────────────────────────────────────────────┤
│                                                                 │
│   ┌─────────────┐                     ┌─────────────────────┐   │
│   │   KALI      │                     │   METASPLOITABLE    │   │
│   │  LINUX      │─────────────────────│        2            │   │
│   │             │    vboxnet0         │                     │   │
│   │ .56.10      │                     │ .56.20              │   │
│   └─────────────┘                     └─────────────────────┘   │
│         │                                      │                │
│         │                                      │                │
│         └──────────────┬───────────────────────┘                │
│                        │                                        │
│                   ┌────┴────┐                                   │
│                   │  HOST   │                                   │
│                   │ .56.1   │                                   │
│                   └─────────┘                                   │
│                                                                 │
└─────────────────────────────────────────────────────────────────┘
```

---

## 📝 Script de Reconocimiento

### network-recon.sh

```bash
#!/bin/bash
#====================================
# Bootcamp Hacking Ético - Semana 02
# Script: Reconocimiento de Red Automatizado
#
# WHY: Automatizar tareas repetitivas de recon
# WHAT FOR: Generar informe rápido de la red
# IMPACT: Ahorro de tiempo en fase inicial
#
# Uso: ./network-recon.sh <red> <objetivo>
# Ejemplo: ./network-recon.sh 192.168.56.0/24 192.168.56.20
#
# ⚠️ ADVERTENCIA: Solo para uso educativo
# en entornos autorizados y controlados.
#====================================

# Colores
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

# Validar argumentos
if [ -z "$1" ] || [ -z "$2" ]; then
    echo -e "${RED}Uso: $0 <red> <objetivo>${NC}"
    echo "Ejemplo: $0 192.168.56.0/24 192.168.56.20"
    exit 1
fi

NETWORK=$1
TARGET=$2
OUTPUT_DIR="recon_$(date +%Y%m%d_%H%M%S)"

echo -e "${GREEN}======================================${NC}"
echo -e "${GREEN}  Network Reconnaissance Script${NC}"
echo -e "${GREEN}======================================${NC}"
echo ""
echo -e "${YELLOW}Red:${NC} $NETWORK"
echo -e "${YELLOW}Objetivo:${NC} $TARGET"
echo -e "${YELLOW}Output:${NC} $OUTPUT_DIR"
echo ""

# Crear directorio de salida
mkdir -p $OUTPUT_DIR

# Fase 1: Información local
echo -e "${GREEN}[+] Fase 1: Información Local${NC}"
echo "=== INFORMACIÓN LOCAL ===" > $OUTPUT_DIR/01-local-info.txt
ip addr >> $OUTPUT_DIR/01-local-info.txt
ip route >> $OUTPUT_DIR/01-local-info.txt
echo -e "${GREEN}    Guardado en 01-local-info.txt${NC}"

# Fase 2: Host Discovery
echo -e "${GREEN}[+] Fase 2: Descubrimiento de Hosts${NC}"
nmap -sn $NETWORK -oN $OUTPUT_DIR/02-hosts.txt > /dev/null 2>&1
HOSTS=$(grep "Nmap scan report" $OUTPUT_DIR/02-hosts.txt | wc -l)
echo -e "${GREEN}    Hosts encontrados: $HOSTS${NC}"

# Fase 3: Port Scan
echo -e "${GREEN}[+] Fase 3: Escaneo de Puertos${NC}"
nmap -sT -sV $TARGET -oN $OUTPUT_DIR/03-ports.txt > /dev/null 2>&1
PORTS=$(grep "open" $OUTPUT_DIR/03-ports.txt | wc -l)
echo -e "${GREEN}    Puertos abiertos: $PORTS${NC}"

# Fase 4: Tabla ARP
echo -e "${GREEN}[+] Fase 4: Tabla ARP${NC}"
ip neigh show > $OUTPUT_DIR/04-arp.txt
echo -e "${GREEN}    Guardado en 04-arp.txt${NC}"

# Resumen
echo ""
echo -e "${GREEN}======================================${NC}"
echo -e "${GREEN}  RESUMEN${NC}"
echo -e "${GREEN}======================================${NC}"
echo -e "${YELLOW}Hosts activos:${NC} $HOSTS"
echo -e "${YELLOW}Puertos abiertos en $TARGET:${NC} $PORTS"
echo ""
echo -e "${GREEN}Archivos generados en:${NC} $OUTPUT_DIR/"
ls -la $OUTPUT_DIR/
echo ""
echo -e "${GREEN}Reconocimiento completado.${NC}"
```

---

## ✅ Criterios de Evaluación

| Criterio      | Puntos  | Descripción                           |
| ------------- | ------- | ------------------------------------- |
| Topología     | 15      | Diagrama claro y preciso              |
| Hosts         | 15      | Identificación correcta de IPs y MACs |
| Servicios     | 20      | Lista completa con versiones          |
| Capturas      | 20      | Al menos 3 capturas .pcapng           |
| Análisis      | 15      | Credenciales FTP, headers HTTP        |
| Script        | 10      | Script funcional                      |
| Documentación | 5       | README profesional                    |
| **Total**     | **100** |                                       |

---

## 🎓 Rúbrica de Evaluación

### Excelente (90-100%)

- Documentación profesional y completa
- Todas las capturas con análisis detallado
- Script funcional con manejo de errores
- Hallazgos bien explicados

### Bueno (70-89%)

- Documentación completa
- Mayoría de capturas analizadas
- Script básico funcional
- Hallazgos identificados

### Suficiente (50-69%)

- Documentación básica
- Algunas capturas
- Script con errores menores
- Hallazgos principales

### Insuficiente (<50%)

- Documentación incompleta
- Pocas o ninguna captura
- Sin script
- Sin análisis

---

## ⏰ Tiempo Estimado

| Fase             | Tiempo         |
| ---------------- | -------------- |
| Descubrimiento   | 30 min         |
| Enumeración      | 45 min         |
| Análisis Tráfico | 60 min         |
| DNS              | 20 min         |
| Documentación    | 45 min         |
| **Total**        | **~3.5 horas** |

---

## 🆘 Recursos de Ayuda

- [Ejercicio 01: Comandos de Red](../2-ejercicios/01-comandos-red.md)
- [Ejercicio 02: Wireshark Básico](../2-ejercicios/02-wireshark-basico.md)
- [Ejercicio 03: Análisis de Tráfico](../2-ejercicios/03-analisis-trafico.md)
- [Ejercicio 04: DNS en Acción](../2-ejercicios/04-dns-en-accion.md)

---

<p align="center">
  <a href="../2-ejercicios/04-dns-en-accion.md">← Ejercicios</a> |
  <a href="../4-recursos/01-lecturas.md">Recursos →</a>
</p>
