# 👥 OSINT de personas y organizaciones

<img src="../0-assets/03-google-dorking.svg" alt="Google Dorking" width="100%">

---

## 🎯 Objetivos de aprendizaje

- Usar operadores de búsqueda avanzados (Google dorking)
- Recolectar correos y empleados con theHarvester
- Extraer metadatos de documentos publicados
- Consultar brechas de datos de forma responsable

---

## 🔍 Google dorking

Los buscadores indexan más de lo que las organizaciones creen. Los **dorks** son búsquedas con operadores que filtran con precisión:

| Operador | Qué hace | Ejemplo |
| --- | --- | --- |
| `site:` | Limita a un dominio | `site:empresa.com` |
| `filetype:` | Un tipo de archivo | `filetype:pdf site:empresa.com` |
| `intitle:` | Palabra en el título | `intitle:"index of"` |
| `inurl:` | Palabra en la URL | `inurl:admin` |
| `-` | Excluye | `site:empresa.com -www` |
| `intext:` | Palabra en el cuerpo | `intext:"contraseña"` |

Combinaciones reveladoras:

```
site:empresa.com filetype:pdf              # documentos publicados
site:empresa.com inurl:login               # paneles de acceso
site:empresa.com intitle:"index of"        # listados de directorios abiertos
"@empresa.com" filetype:xlsx               # hojas con correos
```

La **Google Hacking Database** (GHDB, de Exploit-DB) recopila miles de dorks probados por categoría.

> ⚖️ Buscar en Google es legal. Descargar y usar documentos confidenciales que aparezcan puede no serlo. Reporta el hallazgo; no lo explotes fuera de alcance.

---

## 📧 theHarvester: correos y nombres

**theHarvester** consulta decenas de fuentes públicas (buscadores, CT logs, servicios de OSINT) y agrega correos, subdominios, IP y nombres de una organización:

```bash
theHarvester -d empresa.com -b all
theHarvester -d empresa.com -b bing,crtsh,duckduckgo
```

- `-d`: dominio objetivo
- `-b`: fuentes (*backends*); `all` las usa todas

### El valor del formato de correo

Si encuentras `ana.gomez@empresa.com` y `luis.perez@empresa.com`, deduces el patrón `nombre.apellido@`. Con la lista de empleados de LinkedIn, generas los correos de **toda** la organización sin tocar nada. Esa lista alimenta un ataque de **password spraying** (semana 15) o de phishing.

---

## 📄 Metadatos de documentos

Un PDF o un Word publicado guarda **metadatos**: autor, software, usuario del sistema, rutas internas, a veces nombres de servidores.

```bash
exiftool documento.pdf
```

Campos jugosos: `Author`, `Creator`, `Producer` (versión de software, útil para CVE), nombres de usuario de Windows, rutas `\\servidor\carpeta`.

**FOCA** (Windows) y **metagoofil** automatizan: descargan todos los documentos de un dominio y extraen sus metadatos en lote.

---

## 🔓 Brechas de datos

Cuando un servicio sufre una brecha, los correos y contraseñas filtrados circulan. Saber que un correo aparece en brechas indica contraseñas potencialmente reutilizadas.

- **Have I Been Pwned** (`haveibeenpwned.com`): dice en qué brechas apareció un correo. Tiene API y respeta la privacidad (no entrega contraseñas).

```bash
# Consulta manual en el sitio, o API con clave
curl -s -H "hibp-api-key: TU_CLAVE" \
  "https://haveibeenpwned.com/api/v3/breachedaccount/correo@empresa.com"
```

> ⚖️ Consultar si un correo está en una brecha es legal y hasta recomendable. Comprar o usar las contraseñas filtradas para entrar a cuentas ajenas es delito. En un pentest, esto se acuerda explícitamente.

---

## 🏢 La organización

- **LinkedIn**: organigrama, tecnologías en ofertas de empleo («buscamos experto en Fortinet» revela el firewall).
- **Ofertas de trabajo**: el stack técnico completo suele estar en los requisitos.
- **GitHub / GitLab**: repos de la empresa o de empleados con secretos olvidados (semana 15 de cybersecurity).
- **Redes sociales**: fotos de oficinas (credenciales en pizarras, tarjetas de acceso), eventos, proveedores.

---

## ✅ Comprueba que entendiste

1. Escribe un dork para encontrar hojas de cálculo en un dominio.
2. ¿Cómo conviertes dos correos conocidos en los de toda la empresa?
3. ¿Qué dato de un metadato de PDF sirve para buscar un CVE?

[← Footprinting DNS](02-footprinting-dns.md) · [Siguiente: Infraestructura y tecnologías →](04-infraestructura-tecnologias.md)