# 🏋️ Ejercicio 02: Google dorking y theHarvester

**Tiempo:** 55 min · **Modo:** pasivo · **Herramientas:** navegador, `theHarvester`

---

## 🎯 Objetivo

Recolectar correos, subdominios y nombres de una organización con buscadores y theHarvester.

## Paso 1: Dorks en el navegador

Prueba estos dorks en Google o DuckDuckGo. Usa un dominio grande y público (por ejemplo `owasp.org`) para tener resultados:

```
site:owasp.org filetype:pdf
site:owasp.org inurl:login
intitle:"index of" site:owasp.org
```

**Responde:**
- ¿Cuántos PDF indexados encontraste?
- ¿Algún resultado revela una ruta de administración o un listado de directorio?

## Paso 2: La Google Hacking Database

Abre la **GHDB** en Exploit-DB (`exploit-db.com/google-hacking-database`). Elige la categoría *Files Containing Juicy Info*.

**Responde:**
- Copia dos dorks que te parezcan peligrosos y explica qué exponen.

## Paso 3: theHarvester

```bash
theHarvester -d owasp.org -b duckduckgo,crtsh,bing -f resultado-owasp
```

- `-d`: dominio
- `-b`: fuentes
- `-f`: guarda el reporte (HTML y JSON)

**Responde:**
- ¿Cuántos correos y subdominios reunió?
- Si ves dos correos, ¿cuál es el patrón (`nombre.apellido@`, `inicial+apellido@`...)?

## Paso 4: Del correo a la organización

Con el patrón de correo y una búsqueda de empleados en LinkedIn (`site:linkedin.com "OWASP"`), **en papel**:

**Responde:**
- Genera 3 correos probables de personas reales que veas en LinkedIn (no los uses, es un ejercicio de deducción).
- ¿Para qué ataque posterior sirve esta lista? (pista: semana 15)

## Paso 5: Have I Been Pwned

Visita `haveibeenpwned.com` y consulta **tu propio** correo.

**Responde:**
- ¿En cuántas brechas apareció?
- ¿Por qué esta información es útil para un atacante y qué contramedida la neutraliza? (pista: contraseñas únicas + MFA)

---

## ✅ Al terminar

- [ ] Ejecuté theHarvester y guardé el reporte
- [ ] Deduje el patrón de correos
- [ ] Entiendo cómo una lista de correos habilita un ataque posterior

[← Footprinting DNS](01-footprinting-dns.md) · [Siguiente: Metadatos →](03-metadatos-documentos.md)