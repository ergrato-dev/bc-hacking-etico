# 🏋️ Ejercicio 04: Shodan, Censys y Wayback

**Tiempo:** 60 min · **Modo:** pasivo · **Herramientas:** navegador, `curl`, cuenta gratuita de Shodan

---

## 🎯 Objetivo

Descubrir servicios expuestos e historia de un objetivo sin tocarlo.

## Paso 1: Shodan en el navegador

Crea una cuenta gratuita en `shodan.io`. Busca:

```
product:nginx country:CO
port:3389
"MongoDB Server Information" port:27017
```

**Responde:**
- ¿Qué expone la última búsqueda y por qué es grave? (bases MongoDB sin autenticación)
- Elige **una** IP de resultados y mira su detalle (sin conectarte). ¿Qué puertos y servicios tiene?

## Paso 2: Explora una IP conocida

```bash
# Con la CLI de Shodan (shodan init TU_API_KEY) o en el sitio:
shodan host 45.33.32.156    # scanme.nmap.org, autorizado para pruebas
```

**Responde:**
- ¿Qué puertos reporta Shodan? ¿Coinciden con lo que esperarías de un servidor de pruebas?

## Paso 3: Censys

En `search.censys.io`, busca el mismo host o un dominio.

**Responde:**
- ¿Qué muestra Censys sobre los **certificados** que no viste en Shodan?

## Paso 4: Wayback Machine

```bash
curl -s 'http://web.archive.org/cdx/search/cdx?url=scanme.nmap.org/*&output=text&fl=original&collapse=urlkey' | sort -u | head -30
```

**Responde:**
- ¿Encontraste URLs o rutas que ya no estén en el sitio actual?
- ¿Por qué una ruta vieja puede seguir siendo explotable?

## Paso 5: El mapa final

Reúne todo lo de la semana en un archivo `perfil-objetivo.md` con las secciones: Dominios, IPs/ASN, Subdominios, Correos/Personas, Tecnologías, Servicios expuestos, Hallazgos. Indica para cada bloque **qué herramienta** lo obtuvo.

**Responde:**
- Con este perfil, ¿por dónde empezarías el reconocimiento **activo** de la semana 06 y por qué?

---

## ✅ Al terminar

- [ ] Consulté Shodan y Censys
- [ ] Recuperé URLs históricas con Wayback
- [ ] Tengo un `perfil-objetivo.md` completo con la fuente de cada dato

[← Metadatos](03-metadatos-documentos.md) · [Proyecto →](../3-proyecto/proyecto-reconocimiento-osint.md)