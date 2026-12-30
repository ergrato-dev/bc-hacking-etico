# 🛠️ Herramientas - Semana 04

## Gestión de Vulnerabilidades y Documentación

---

## 📊 Bases de Datos de Vulnerabilidades

### CVE/NVD

| Herramienta     | URL                                    | Uso                         |
| --------------- | -------------------------------------- | --------------------------- |
| **NVD**         | https://nvd.nist.gov/                  | Base de datos oficial NIST  |
| **CVE.org**     | https://cve.org/                       | Registro oficial de CVEs    |
| **CVE Details** | https://www.cvedetails.com/            | Estadísticas y búsqueda     |
| **Vulners**     | https://vulners.com/                   | Agregador múltiples fuentes |
| **VulnDB**      | https://vulndb.cyberriskanalytics.com/ | Base de datos comercial     |

### Búsqueda de Exploits

| Herramienta      | Instalación                      | Uso                        |
| ---------------- | -------------------------------- | -------------------------- |
| **searchsploit** | `sudo apt install exploitdb`     | Búsqueda local de exploits |
| **Exploit-DB**   | https://www.exploit-db.com/      | Base web de exploits       |
| **Packet Storm** | https://packetstormsecurity.com/ | Exploits y herramientas    |

```bash
# Uso de searchsploit
searchsploit apache 2.4
searchsploit -m 12345  # Copiar exploit
searchsploit --update  # Actualizar base de datos
```

---

## 🔴 MITRE ATT&CK Tools

### ATT&CK Navigator

| Herramienta         | URL                                              | Descripción              |
| ------------------- | ------------------------------------------------ | ------------------------ |
| **Navigator Web**   | https://mitre-attack.github.io/attack-navigator/ | Versión web              |
| **Navigator Local** | GitHub                                           | Versión local instalable |

```bash
# Instalar Navigator localmente
git clone https://github.com/mitre-attack/attack-navigator.git
cd attack-navigator/nav-app
npm install
npm start
```

### Otras Herramientas ATT&CK

| Herramienta         | Propósito                  |
| ------------------- | -------------------------- |
| **MITRE CAR**       | Cyber Analytics Repository |
| **Atomic Red Team** | Tests por técnica ATT&CK   |
| **CALDERA**         | Simulación de adversarios  |

```bash
# Atomic Red Team
git clone https://github.com/redcanaryco/atomic-red-team.git

# Ejecutar test específico
Invoke-AtomicTest T1059.001  # PowerShell (Windows)
```

---

## 📋 Calculadoras CVSS

### Web

| Herramienta          | URL                                                  |
| -------------------- | ---------------------------------------------------- |
| **FIRST Calculator** | https://www.first.org/cvss/calculator/3.1            |
| **NVD Calculator**   | https://nvd.nist.gov/vuln-metrics/cvss/v3-calculator |
| **CVSS v4.0**        | https://www.first.org/cvss/v4-0/                     |

### CLI

```bash
# cvss - Python library
pip install cvss

# Uso en Python
from cvss import CVSS3
c = CVSS3("CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:C/C:H/I:H/A:H")
print(c.scores())  # (10.0, 10.0, 10.0)
```

---

## 📝 Herramientas de Documentación

### Editores Markdown

| Herramienta  | Plataforma | Características      |
| ------------ | ---------- | -------------------- |
| **VS Code**  | Multi      | Extensiones Markdown |
| **Obsidian** | Multi      | Knowledge base       |
| **Typora**   | Multi      | WYSIWYG Markdown     |
| **Notion**   | Web        | Colaborativo         |

### Generadores de Reportes

| Herramienta  | Tipo        | Uso                    |
| ------------ | ----------- | ---------------------- |
| **Dradis**   | Web         | Framework de reporting |
| **Faraday**  | Desktop/Web | Gestión de pentests    |
| **Serpico**  | Web         | Generador de reportes  |
| **PlexTrac** | SaaS        | Plataforma comercial   |

```bash
# Instalar Dradis
docker run -d -p 3000:3000 dradis/dradis

# Instalar Serpico
git clone https://github.com/SerpicoProject/Serpico.git
cd Serpico
docker-compose up
```

### Capturas y Evidencias

| Herramienta    | Uso                         |
| -------------- | --------------------------- |
| **Flameshot**  | Screenshots con anotaciones |
| **Greenshot**  | Screenshots Windows         |
| **asciinema**  | Grabación de terminal       |
| **OBS Studio** | Grabación de video          |

```bash
# Instalar Flameshot
sudo apt install flameshot

# Uso
flameshot gui  # Captura interactiva

# asciinema - Grabar terminal
pip install asciinema
asciinema rec output.cast
asciinema play output.cast
```

---

## 🗂️ Gestión de Proyectos de Pentest

### Notas y Organización

| Herramienta    | Tipo    | Características         |
| -------------- | ------- | ----------------------- |
| **CherryTree** | Desktop | Notas jerárquicas       |
| **Joplin**     | Multi   | Markdown, sync          |
| **KeepNote**   | Desktop | Clásico para pentesting |
| **Notion**     | Web     | Templates, colaboración |

```bash
# Instalar CherryTree
sudo apt install cherrytree

# Instalar Joplin
wget -O - https://raw.githubusercontent.com/laurent22/joplin/dev/Joplin_install_and_update.sh | bash
```

### Gestión de Hallazgos

| Herramienta           | Descripción                 |
| --------------------- | --------------------------- |
| **DefectDojo**        | Gestión de vulnerabilidades |
| **Faraday**           | IDE de pentesting           |
| **OWASP Defect Dojo** | Open source, integraciones  |

```bash
# DefectDojo con Docker
git clone https://github.com/DefectDojo/django-DefectDojo.git
cd django-DefectDojo
./dc-build.sh
./dc-up.sh
```

---

## 🔧 Frameworks de Metodología

### Checklists Automatizadas

| Herramienta    | Enfoque                  |
| -------------- | ------------------------ |
| **OWASP ZAP**  | Escaneo web automatizado |
| **Burp Suite** | Proxy + scanner          |
| **Nuclei**     | Templates de detección   |

```bash
# Nuclei - Escaneo basado en templates
go install -v github.com/projectdiscovery/nuclei/v2/cmd/nuclei@latest

# Escanear con templates OWASP
nuclei -u https://target.com -t cves/
nuclei -u https://target.com -t owasp/
```

### OWASP Testing Automation

| Herramienta   | Uso                       |
| ------------- | ------------------------- |
| **OWASP ZAP** | Scanner gratuito          |
| **Arachni**   | Scanner web               |
| **Nikto**     | Scanner de servidores web |

---

## 📈 Métricas y Visualización

### Dashboards

| Herramienta  | Tipo          |
| ------------ | ------------- |
| **Grafana**  | Visualización |
| **Kibana**   | ELK Stack     |
| **Power BI** | Microsoft     |

### Reportes Visuales

| Herramienta    | Uso              |
| -------------- | ---------------- |
| **draw.io**    | Diagramas        |
| **Lucidchart** | Diagramas online |
| **Canva**      | Infografías      |

---

## 💻 Instalación Rápida

### Script de Setup

```bash
#!/bin/bash
# setup-week04-tools.sh

echo "Instalando herramientas Semana 04..."

# Bases de datos y búsqueda
sudo apt update
sudo apt install -y exploitdb

# Documentación
sudo apt install -y cherrytree flameshot

# Python tools
pip install cvss
pip install asciinema

# Nuclei
go install -v github.com/projectdiscovery/nuclei/v2/cmd/nuclei@latest

echo "Actualizando searchsploit..."
searchsploit --update

echo "Instalación completada!"
```

---

## 📚 Recursos de Templates

### Repositorios Útiles

| Repo                          | Contenido              |
| ----------------------------- | ---------------------- |
| **public-pentesting-reports** | Reportes públicos      |
| **pentest-report-templates**  | Plantillas de reportes |
| **PTES-templates**            | Plantillas PTES        |

```bash
# Clonar templates
git clone https://github.com/juliocesarfort/public-pentesting-reports.git
git clone https://github.com/hmaverickadams/TCM-Security-Report-Template.git
```

---

## 🎯 Herramienta del Día

| Día       | Herramienta      | Practica            |
| --------- | ---------------- | ------------------- |
| Lunes     | searchsploit     | Buscar 5 CVEs       |
| Martes    | ATT&CK Navigator | Crear un layer      |
| Miércoles | CVSS Calculator  | Calcular 3 scores   |
| Jueves    | CherryTree       | Organizar notas     |
| Viernes   | Flameshot        | Documentar hallazgo |

---

<p align="center">
  <a href="02-videos.md">← Documentación</a> |
  <a href="../5-glosario/glosario-metodologias.md">Glosario →</a>
</p>
