# 🛠️ Herramientas - Semana 05

## Reconocimiento pasivo

---

## 🌐 DNS y dominios

| Herramienta | Instalación | Uso |
| --- | --- | --- |
| **whois** | preinstalado en Kali | Propiedad del dominio e IP |
| **dig** | `apt install dnsutils` | Consultar registros DNS |
| **subfinder** | `apt install subfinder` | Subdominios por fuentes pasivas |
| **amass** | `apt install amass` | Mapeo pasivo de superficie |

## 📧 OSINT de personas

| Herramienta | Instalación | Uso |
| --- | --- | --- |
| **theHarvester** | preinstalado en Kali | Correos, subdominios, nombres |
| **Maltego** | preinstalado (edición Community) | Correlación visual de entidades |
| **SpiderFoot** | `pip install spiderfoot` | Automatización OSINT |
| **h8mail** | `pip install h8mail` | Correos en brechas |

## 📄 Metadatos y documentos

| Herramienta | Instalación | Uso |
| --- | --- | --- |
| **exiftool** | `apt install libimage-exiftool-perl` | Metadatos de archivos |
| **metagoofil** | `apt install metagoofil` | Descarga y extrae metadatos en lote |

## 🛰️ Infraestructura

| Herramienta | URL / Instalación | Uso |
| --- | --- | --- |
| **Shodan** | shodan.io + `pip install shodan` | Dispositivos y servicios expuestos |
| **Censys** | search.censys.io | Certificados y superficie |
| **whatweb** | preinstalado en Kali | Tecnologías de un sitio |
| **gau** | `go install .../gau` | URLs históricas (Wayback, CommonCrawl) |

> 🔑 Varias requieren una clave de API gratuita (Shodan, Censys, HIBP). Regístrate con un correo que no sea el personal.

---

<p align="center">
  <a href="02-videos.md">← Documentación</a> |
  <a href="../5-glosario/glosario-osint.md">Glosario →</a>
</p>