# 🛠️ Herramientas - Semana 07

## Escaneo de puertos y servicios

---

## 🎯 Escaneo

| Herramienta | Instalación | Uso |
| --- | --- | --- |
| **nmap** | preinstalado en Kali | Escaneo de puertos, versiones, SO, NSE |
| **masscan** | `apt install masscan` | Escaneo masivo ultrarrápido de puertos |
| **rustscan** | `apt install rustscan` | Descubre puertos rápido y pasa a nmap |

## 🔎 Explotación derivada

| Herramienta | Instalación | Uso |
| --- | --- | --- |
| **searchsploit** | `apt install exploitdb` | Busca exploits por producto y versión |

## 📋 Comandos de referencia

| Objetivo | Comando |
| --- | --- |
| Hosts vivos | `nmap -sn 192.168.56.0/24` |
| Todos los puertos | `sudo nmap -sS -p- -T4 objetivo` |
| Versiones + scripts | `sudo nmap -sV -sC objetivo` |
| SO | `sudo nmap -O objetivo` |
| Agresivo | `sudo nmap -A objetivo` |
| UDP comunes | `sudo nmap -sU --top-ports 20 objetivo` |
| Vulnerabilidades (lab) | `sudo nmap --script vuln objetivo` |
| Guardar todo | `-oA nombre` |

---

<p align="center">
  <a href="02-videos.md">← Documentación</a> |
  <a href="../5-glosario/glosario-nmap.md">Glosario →</a>
</p>