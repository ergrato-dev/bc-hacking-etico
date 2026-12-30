# 🛠️ Herramientas - Semana 16

## Escalada de privilegios en Linux

---

## 🔎 Enumeración

| Herramienta | Instalación | Uso |
| --- | --- | --- |
| **linpeas** | descarga de PEASS-ng | Enumeración exhaustiva |
| **LinEnum** | descarga de GitHub | Enumeración clásica |
| **lse** (linux-smart-enumeration) | descarga de GitHub | Enumeración por niveles |
| **pspy** | descarga de GitHub | Procesos y cron sin privilegios |
| **linux-exploit-suggester** | descarga de GitHub | Exploits de kernel sugeridos |

## 📋 Comandos manuales clave

| Objetivo | Comando |
| --- | --- |
| Quién soy | `id`, `sudo -l` |
| SUID / SGID | `find / -perm -4000 -type f 2>/dev/null` |
| Capabilities | `getcap -r / 2>/dev/null` |
| Cron | `cat /etc/crontab`, `ls -la /etc/cron.*` |
| Escribibles | `find / -writable -type f 2>/dev/null` |
| Kernel | `uname -a` |
| Servicios locales | `ss -tlnp` |

## 🧰 Referencia

| Recurso | URL |
| --- | --- |
| **GTFOBins** | https://gtfobins.github.io/ |
| **HackTricks** | https://book.hacktricks.wiki/ |

---

<p align="center">
  <a href="02-videos.md">← Documentación</a> |
  <a href="../5-glosario/glosario-privesc-linux.md">Glosario →</a>
</p>