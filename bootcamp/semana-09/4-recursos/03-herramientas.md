# 🛠️ Herramientas - Semana 09

## Web Hacking II

---

## 🧰 Interceptación y enumeración

| Herramienta | Instalación | Uso |
| --- | --- | --- |
| **Burp Suite** | preinstalado en Kali | IDOR (Intruder), manipular peticiones |
| **ffuf** | preinstalado en Kali | Forced browsing de rutas admin |
| **nikto** | preinstalado en Kali | Configuraciones inseguras |

## 🔧 Específicas

| Herramienta | Instalación | Uso |
| --- | --- | --- |
| **git-dumper** | `pip install git-dumper` | Descargar un `.git/` expuesto |
| **curl** | preinstalado | Cabeceras, métodos HTTP, archivos expuestos |
| **wfuzz** | `apt install wfuzz` | Fuzzing de parámetros y rutas |

## 📖 Referencia de cabeceras y credenciales

| Recurso | Ruta / URL |
| --- | --- |
| Credenciales por defecto | `/usr/share/seclists/Passwords/Default-Credentials/` |
| Payloads de traversal | `/usr/share/seclists/Fuzzing/LFI/` |
| Evaluar cabeceras | https://securityheaders.com/ |

---

<p align="center">
  <a href="02-videos.md">← Documentación</a> |
  <a href="../5-glosario/glosario-web-avanzado.md">Glosario →</a>
</p>