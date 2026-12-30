# 🛠️ Herramientas - Semana 12

## Análisis de vulnerabilidades

---

## 🛰️ Escáneres

| Herramienta | Instalación | Uso |
| --- | --- | --- |
| **OpenVAS / GVM** | `sudo gvm-setup` (Kali) | Escáner libre completo |
| **Nessus Essentials** | `.deb` de Tenable | Escáner estándar (gratis 16 IP) |
| **nuclei** | `apt install nuclei` | Escaneo por plantillas |
| **nmap --script vuln** | preinstalado | Verificación puntual |

## 🔎 Verificación y triage

| Herramienta | Instalación | Uso |
| --- | --- | --- |
| **searchsploit** | `apt install exploitdb` | Buscar exploits |
| **nmap NSE** | preinstalado | Confirmar hallazgos |
| **nc / curl** | preinstalado | Comprobar banners y versiones |

## 📊 Priorización

| Recurso | URL |
| --- | --- |
| NVD | https://nvd.nist.gov/ |
| CISA KEV | https://www.cisa.gov/known-exploited-vulnerabilities-catalog |
| EPSS | https://www.first.org/epss/ |

---

<p align="center">
  <a href="02-videos.md">← Documentación</a> |
  <a href="../5-glosario/glosario-vulnerabilidades.md">Glosario →</a>
</p>