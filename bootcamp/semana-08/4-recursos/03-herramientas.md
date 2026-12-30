# 🛠️ Herramientas - Semana 08

## Web Hacking I

---

## 🧰 Proxy e interceptación

| Herramienta | Instalación | Uso |
| --- | --- | --- |
| **Burp Suite** | preinstalado en Kali (Community) | Proxy, Repeater, Intruder |
| **OWASP ZAP** | preinstalado en Kali | Alternativa libre a Burp |
| **FoxyProxy** | extensión de Firefox | Conmutar el proxy con un clic |

## 💉 Inyección

| Herramienta | Instalación | Uso |
| --- | --- | --- |
| **sqlmap** | preinstalado en Kali | Detectar y explotar SQLi |

## 🔐 Autenticación

| Herramienta | Instalación | Uso |
| --- | --- | --- |
| **hydra** | preinstalado en Kali | Fuerza bruta de login |
| **Burp Intruder** | dentro de Burp | Fuerza bruta y fuzzing (Community: lento) |

## 🎯 Blancos de práctica (locales/legales)

| Blanco | Cómo |
| --- | --- |
| **OWASP Juice Shop** | `docker run --rm -d -p 3000:3000 bkimminich/juice-shop:v17.1.1` |
| **DVWA** | `docker run --rm -d -p 8080:80 vulnerables/web-dvwa:1.9` |
| **PortSwigger Academy** | laboratorios en línea gratuitos |

## 📖 Wordlists

| Uso | Ruta |
| --- | --- |
| Contraseñas | `/usr/share/seclists/Passwords/` |
| Usuarios | `/usr/share/seclists/Usernames/` |

---

<p align="center">
  <a href="02-videos.md">← Documentación</a> |
  <a href="../5-glosario/glosario-web.md">Glosario →</a>
</p>