# 🏋️ Ejercicio 03: Metadatos de documentos

**Tiempo:** 55 min · **Modo:** pasivo · **Herramientas:** `exiftool`, `curl`

---

## 🎯 Objetivo

Extraer información sensible de los metadatos de documentos publicados.

## Paso 1: Crea un documento con metadatos

Para ver el efecto sin exponer a nadie, genera tu propio PDF:

```bash
mkdir -p ~/osint/meta && cd ~/osint/meta
echo "Documento de prueba" > nota.txt
# Convierte a PDF (en Kali: libreoffice o enscript+ps2pdf)
libreoffice --headless --convert-to pdf nota.txt 2>/dev/null
exiftool nota.pdf
```

**Responde:**
- ¿Qué campos `Creator`, `Producer` y `Author` aparecen?
- ¿Qué versión de software delata? ¿Cómo buscarías un CVE de esa versión? (semana 12)

## Paso 2: Modifica y limpia metadatos

```bash
exiftool -Author="Ana Gomez" -Title="Interno" nota.pdf
exiftool nota.pdf | grep -Ei 'author|title'
# Ahora límpialos (así debería publicarse)
exiftool -all= nota.pdf
exiftool nota.pdf | grep -Ei 'author|title' || echo "Metadatos limpios"
```

**Responde:**
- ¿Por qué una organización debería limpiar metadatos antes de publicar?

## Paso 3: Documentos reales

Descarga un PDF público de una organización grande (aquí, una guía del NIST) y examínalo:

```bash
curl -sL -o informe.pdf 'https://nvlpubs.nist.gov/nistpubs/Legacy/SP/nistspecialpublication800-115.pdf'
exiftool informe.pdf | grep -Ei 'author|creator|producer|create date'
```

**Responde:**
- ¿Qué software y qué fechas revela?
- ¿Ves nombres de personas o rutas de sistema?

## Paso 4: En lote (teoría)

**metagoofil** descarga todos los documentos de un dominio y extrae sus metadatos:

```bash
metagoofil -d empresa.com -t pdf,docx,xlsx -l 50 -o resultados
```

**Responde:**
- ¿Qué patrón buscarías en los campos `Author` de 50 documentos? (pista: usuarios de dominio Windows)

---

## ✅ Al terminar

- [ ] Vi y modifiqué metadatos con exiftool
- [ ] Limpié los metadatos de un documento
- [ ] Entiendo cómo `Author` revela usuarios de la organización

[← Google dorking](02-google-dorking-theharvester.md) · [Siguiente: Shodan y Wayback →](04-shodan-wayback.md)