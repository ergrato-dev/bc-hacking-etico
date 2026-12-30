# 🛠️ Herramientas - Semana 06

## Enumeración activa

---

## 🔦 Descubrimiento de hosts

| Herramienta | Instalación | Uso |
| --- | --- | --- |
| **arp-scan** | `apt install arp-scan` | Hosts vivos en la LAN por ARP |
| **fping** | `apt install fping` | Barrido ICMP de un rango |

## 🌐 Enumeración DNS

| Herramienta | Instalación | Uso |
| --- | --- | --- |
| **gobuster** | preinstalado en Kali | `dns`, `dir`, `vhost` |
| **dnsenum** | preinstalado en Kali | Enumeración DNS todo en uno |
| **dnsx** | `apt install dnsx` | Resolución masiva y filtrado |
| **dnsgen / gotator** | `pip install dnsgen` | Permutaciones de nombres |

## 📂 Enumeración web

| Herramienta | Instalación | Uso |
| --- | --- | --- |
| **ffuf** | preinstalado en Kali | Fuzzing rápido y flexible |
| **feroxbuster** | `apt install feroxbuster` | Fuerza bruta recursiva |
| **whatweb** | preinstalado en Kali | Identificar tecnologías |
| **nikto** | preinstalado en Kali | Barrido de problemas conocidos |

## 📖 Wordlists

| Recurso | Ruta en Kali |
| --- | --- |
| **SecLists** | `/usr/share/seclists/` (si falta: `apt install seclists`) |
| Subdominios | `Discovery/DNS/subdomains-top1million-5000.txt` |
| Directorios | `Discovery/Web-Content/common.txt` |

---

<p align="center">
  <a href="02-videos.md">← Documentación</a> |
  <a href="../5-glosario/glosario-enumeracion.md">Glosario →</a>
</p>