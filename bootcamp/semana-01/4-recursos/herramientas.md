# 🛠️ Herramientas - Semana 01

## Introducción

Software necesario para completar la Semana 01 y prepararte para el bootcamp.

> **WHY:** Tener las herramientas correctas desde el inicio.  
> **WHAT FOR:** Crear un entorno de trabajo profesional.  
> **IMPACT:** Productividad y eficiencia durante todo el bootcamp.

---

## 💻 Software de Virtualización

### VirtualBox (Recomendado)

| Característica          | Detalle                                       |
| ----------------------- | --------------------------------------------- |
| **Sitio oficial**       | [virtualbox.org](https://www.virtualbox.org/) |
| **Licencia**            | GPL v2 (Gratuito)                             |
| **Plataformas**         | Windows, macOS, Linux                         |
| **Versión recomendada** | 7.0.x o superior                              |

```bash
# Verificar versión instalada
VBoxManage --version
```

### Alternativas

| Software                      | Pros                      | Contras                        |
| ----------------------------- | ------------------------- | ------------------------------ |
| **VMware Workstation Player** | Mejor rendimiento         | Algunas limitaciones gratuitas |
| **VMware Fusion** (macOS)     | Soporte Apple Silicon     | De pago                        |
| **Hyper-V** (Windows Pro)     | Integrado en Windows      | Solo Windows Pro/Enterprise    |
| **UTM** (macOS M1/M2/M3)      | Nativo para Apple Silicon | Menos herramientas             |
| **QEMU/KVM** (Linux)          | Muy potente               | Configuración compleja         |

---

## 🐉 Sistemas Operativos

### Kali Linux

| Característica     | Detalle                           |
| ------------------ | --------------------------------- |
| **Sitio oficial**  | [kali.org](https://www.kali.org/) |
| **Versión actual** | 2026.3 (publicada el 2026-10-26)  |
| **Tipo**           | Rolling release                   |
| **Base**           | Debian                            |

**Descargas disponibles:**

- Installer (ISO) - Instalación personalizada
- Virtual Machines - Listo para usar
- Live Boot - Sin instalación
- ARM - Raspberry Pi, etc.

### Metasploitable 2

| Característica | Detalle                                                         |
| -------------- | --------------------------------------------------------------- |
| **Descarga**   | [SourceForge](https://sourceforge.net/projects/metasploitable/) |
| **Tipo**       | VM vulnerable para prácticas                                    |
| **Base**       | Ubuntu 8.04                                                     |
| **Uso**        | Máquina víctima para labs                                       |

⚠️ **NUNCA** conectar Metasploitable a internet o red real.

### Otras VMs Útiles (Futuro)

| VM                | Propósito        | Semana |
| ----------------- | ---------------- | ------ |
| **DVWA**          | Web hacking      | 8-10   |
| **OWASP WebGoat** | Web hacking      | 8-10   |
| **Vulnhub VMs**   | Práctica variada | Varias |
| **Windows 10/11** | Víctima Windows  | 17-19  |

---

## 🔧 Herramientas Preinstaladas en Kali

### Categorías Principales (Menú de Kali)

```
┌─ Information Gathering ────────────────────────┐
│  nmap, maltego, recon-ng, theharvester         │
└────────────────────────────────────────────────┘

┌─ Vulnerability Analysis ───────────────────────┐
│  nikto, openvas, nessus, legion                │
└────────────────────────────────────────────────┘

┌─ Web Application Analysis ─────────────────────┐
│  burpsuite, zaproxy, sqlmap, wpscan            │
└────────────────────────────────────────────────┘

┌─ Password Attacks ─────────────────────────────┐
│  john, hashcat, hydra, medusa                  │
└────────────────────────────────────────────────┘

┌─ Wireless Attacks ─────────────────────────────┐
│  aircrack-ng, wifite, kismet, fern             │
└────────────────────────────────────────────────┘

┌─ Exploitation Tools ───────────────────────────┐
│  metasploit, searchsploit, crackmapexec        │
└────────────────────────────────────────────────┘

┌─ Sniffing & Spoofing ──────────────────────────┐
│  wireshark, ettercap, bettercap, tcpdump       │
└────────────────────────────────────────────────┘

┌─ Post Exploitation ────────────────────────────┐
│  mimikatz, empire, bloodhound                   │
└────────────────────────────────────────────────┘

┌─ Forensics ────────────────────────────────────┐
│  autopsy, binwalk, foremost, volatility        │
└────────────────────────────────────────────────┘
```

### Verificar Herramientas Instaladas

```bash
# WHY: Confirmar que las herramientas están disponibles
# WHAT FOR: Preparar el entorno para las prácticas
# IMPACT: Evitar sorpresas durante los ejercicios

# Verificar herramientas esenciales
which nmap && nmap --version
which msfconsole && msfconsole -v
which burpsuite
which sqlmap && sqlmap --version
which hydra && hydra -h | head -3
```

---

## 📦 Herramientas Adicionales Recomendadas

### Para Instalar en Kali

```bash
# Herramientas útiles no incluidas por defecto
sudo apt install -y \
    golang \
    pipx \
    feroxbuster \
    seclists \
    wordlists \
    rlwrap \
    jq \
    bat \
    exa \
    fzf
```

### Descripción de Herramientas Adicionales

| Herramienta     | Uso                                   |
| --------------- | ------------------------------------- |
| **golang**      | Compilar herramientas en Go           |
| **pipx**        | Instalar herramientas Python aisladas |
| **feroxbuster** | Directory bruteforcing rápido         |
| **seclists**    | Colección de wordlists                |
| **rlwrap**      | Mejorar shells reversas               |
| **jq**          | Procesar JSON en terminal             |
| **bat**         | cat mejorado con syntax highlighting  |
| **exa**         | ls mejorado                           |
| **fzf**         | Fuzzy finder para terminal            |

---

## 🌐 Herramientas Online

### Reconocimiento

| Herramienta        | URL                | Uso                          |
| ------------------ | ------------------ | ---------------------------- |
| **Shodan**         | shodan.io          | Buscador de dispositivos     |
| **Censys**         | censys.io          | Similar a Shodan             |
| **crt.sh**         | crt.sh             | Certificados SSL/subdominios |
| **SecurityTrails** | securitytrails.com | Historial DNS                |
| **BuiltWith**      | builtwith.com      | Tecnologías de sitios web    |

### Análisis de Vulnerabilidades

| Herramienta     | URL            | Uso                             |
| --------------- | -------------- | ------------------------------- |
| **CVE Details** | cvedetails.com | Base de datos CVE               |
| **Exploit-DB**  | exploit-db.com | Exploits públicos               |
| **VulnDB**      | vulndb.com     | Vulnerabilidades                |
| **NVD**         | nvd.nist.gov   | National Vulnerability Database |

### Utilidades

| Herramienta      | URL                      | Uso                          |
| ---------------- | ------------------------ | ---------------------------- |
| **CyberChef**    | gchq.github.io/CyberChef | Encodings, crypto, etc.      |
| **RequestBin**   | requestbin.com           | Capturar HTTP requests       |
| **Webhook.site** | webhook.site             | Similar a RequestBin         |
| **regex101**     | regex101.com             | Probar expresiones regulares |

---

## 📱 Apps Móviles Útiles

### Para Aprendizaje

| App           | Plataforma  | Uso                       |
| ------------- | ----------- | ------------------------- |
| **TryHackMe** | iOS/Android | Practicar desde el móvil  |
| **Termux**    | Android     | Terminal Linux en Android |
| **Hacker101** | iOS/Android | CTFs básicos              |

---

## 🗂️ Estructura de Carpetas Recomendada

```bash
# Crear estructura organizada en Kali
mkdir -p ~/bootcamp/{
    semana-{01..24},
    herramientas,
    wordlists,
    exploits,
    scripts,
    notas,
    reportes
}

# Estructura resultante:
~/bootcamp/
├── semana-01/
├── semana-02/
├── ...
├── semana-24/
├── herramientas/
├── wordlists/
├── exploits/
├── scripts/
├── notas/
└── reportes/
```

---

## 📥 Wordlists Esenciales

### Ubicación en Kali

```bash
# Wordlists incluidas en Kali
ls /usr/share/wordlists/

# Principales:
# - rockyou.txt (passwords)
# - dirb/ (directorios web)
# - dirbuster/ (directorios web)
# - wfuzz/ (fuzzing)
```

### Descomprimir rockyou.txt

```bash
# rockyou viene comprimido
sudo gunzip /usr/share/wordlists/rockyou.txt.gz

# Verificar
wc -l /usr/share/wordlists/rockyou.txt
# Aproximadamente 14 millones de passwords
```

### SecLists (Recomendado)

```bash
# Instalar SecLists
sudo apt install seclists

# Ubicación
ls /usr/share/seclists/
# Discovery/, Fuzzing/, Passwords/, Usernames/, etc.
```

---

## 🎯 Checklist de Herramientas Semana 01

- [ ] VirtualBox instalado y funcionando
- [ ] Kali Linux importado/instalado
- [ ] Metasploitable 2 configurado
- [ ] Sistema Kali actualizado (`apt update && apt upgrade`)
- [ ] Estructura de carpetas creada
- [ ] Wordlists disponibles (rockyou descomprimido)
- [ ] Herramientas básicas verificadas (nmap, msfconsole)

---

<p align="center">
  <a href="videos-tutoriales.md">← Documentación</a> |
  <a href="../5-glosario/glosario-semana-01.md">Siguiente: Glosario →</a>
</p>
