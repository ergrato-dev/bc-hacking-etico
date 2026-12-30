# 🖥️ Infraestructura y tecnologías

<img src="../0-assets/04-shodan.svg" alt="Shodan y servicios expuestos" width="100%">

---

## 🎯 Objetivos de aprendizaje

- Descubrir servicios expuestos con Shodan y Censys
- Identificar tecnologías web sin tocar el objetivo
- Usar Wayback Machine y Certificate Transparency
- Encontrar secretos filtrados en repositorios

---

## 🛰️ Shodan: el buscador de dispositivos

Mientras Google indexa **páginas**, **Shodan** indexa **dispositivos y servicios** conectados a internet: servidores, cámaras, routers, bases de datos, sistemas industriales. Escanea toda la internet y guarda los *banners* (la presentación de cada servicio).

```bash
# En el sitio shodan.io o con la CLI
shodan host 203.0.113.10          # todo sobre una IP
shodan search 'hostname:empresa.com'
shodan search 'org:"Empresa SA" port:3389'   # RDP expuesto
```

Filtros útiles: `port:`, `org:`, `product:`, `country:`, `hostname:`, `ssl:`.

Shodan ya **escaneó** el objetivo; tú solo consultas su base. Por eso sigue siendo **pasivo** para ti: no envías nada al objetivo. **Censys** es una alternativa con enfoque en certificados y una excelente vista de la superficie de ataque.

> 🔎 Hallazgos típicos en Shodan: bases de datos sin contraseña, paneles de administración, RDP y VNC abiertos, versiones de software con CVE conocidos.

---

## 🧱 Identificar tecnologías web

Saber qué corre un sitio sin «tocarlo» de forma intrusiva:

- **Wappalyzer** / **BuiltWith** (extensión o web): CMS, frameworks, analytics, CDN.
- **whatweb**: desde la terminal.

```bash
whatweb https://empresa.com
```

Revela servidor (nginx, Apache, IIS), CMS (WordPress, Joomla), lenguajes, librerías JavaScript y, a veces, versiones. Una versión concreta de WordPress o de una librería te lleva directo a sus CVE (semana 12).

> ⚠️ Una sola petición `whatweb` a un sitio es mínima, pero técnicamente ya es contacto. Para ser 100 % pasivo, apóyate en Wappalyzer sobre datos cacheados o en los banners de Shodan.

---

## 🕰️ Wayback Machine

El **Internet Archive** (`web.archive.org`) guarda versiones antiguas de los sitios. Sirve para:

- Ver endpoints, formularios o rutas **que ya no existen** pero quizá siguen activos.
- Encontrar comentarios, correos o tecnologías de versiones viejas.
- Recuperar un `robots.txt` histórico que lista rutas «ocultas».

```bash
# Todas las URLs que el archivo conoce de un dominio
curl -s 'http://web.archive.org/cdx/search/cdx?url=*.empresa.com/*&output=text&fl=original&collapse=urlkey' | sort -u
```

**gau** y **waymore** automatizan esta recolección de URLs históricas.

---

## 📜 Certificate Transparency, otra vez

Ya lo viste para subdominios. Además, los certificados revelan:

- **Nombres alternativos** (SAN): un certificado para `empresa.com` puede listar `vpn.empresa.com`, `correo.empresa.com`.
- **Dominios hermanos**: otras marcas de la misma organización.
- **Fechas**: un certificado recién emitido delata un servicio nuevo.

`crt.sh`, **Censys** y `cert.sh` consultan estos logs.

---

## 🔑 Secretos en repositorios

Desarrolladores suben por error claves de API, contraseñas y tokens a GitHub. Buscar en código público:

```
# En el buscador de GitHub
"empresa.com" password
org:empresa-sa "api_key"
```

Herramientas: **trufflehog**, **gitleaks** (lo viste como defensa en cybersecurity, semana 15) y **github-dorks**. Un token válido puede dar acceso directo a la nube de la organización.

> ⚖️ Encontrar un secreto no autoriza a usarlo. En un pentest se documenta como hallazgo crítico; fuera de alcance, se reporta de forma responsable.

---

## 🗺️ Juntar las piezas

Al terminar el reconocimiento pasivo tienes el mapa:

```
empresa.com
├── IPs: 203.0.113.0/24 (ASN 64500)
├── Subdominios: www, vpn, dev, correo, admin
├── Correo: Google Workspace, formato nombre.apellido@
├── Tecnologías: nginx, WordPress 6.1, Cloudflare
├── Empleados: 40 en LinkedIn, 12 correos confirmados
└── Hallazgos: dev.empresa.com expuesto, token en GitHub
```

Ese mapa decide por dónde empezar el reconocimiento **activo** de la semana 06.

---

## ✅ Comprueba que entendiste

1. ¿Por qué consultar Shodan es pasivo aunque veas puertos abiertos?
2. ¿Qué dos cosas útiles encuentras en Wayback Machine?
3. ¿Qué harías al encontrar una clave de API de la empresa en GitHub, dentro de un pentest autorizado?

[← OSINT de personas](03-osint-personas.md) · [Ejercicios →](../2-ejercicios/01-footprinting-dns.md)