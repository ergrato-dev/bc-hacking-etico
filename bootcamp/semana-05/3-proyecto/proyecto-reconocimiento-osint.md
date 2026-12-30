# 🎯 Proyecto: Informe de reconocimiento pasivo (OSINT)

<!-- uso-ia:inicio -->
> [!IMPORTANT]
> **Declara el uso de IA.** Tu entrega incluye un archivo `USO-IA.md`, también si no usaste IA. Sin él
> no se evalúa. Copia la [plantilla](../../../docs/plantillas/USO-IA.md) y lee la [política de uso de IA](../../../docs/uso-de-ia.md).
<!-- uso-ia:fin -->

## 📋 Descripción

Realizarás un **reconocimiento 100 % pasivo** de un objetivo autorizado y entregarás un informe profesional de footprinting, como el que abre un pentest real (fase *Intelligence Gathering* de PTES).

> ⚖️ **Objetivo autorizado.** Usa **uno** de estos, nunca un tercero sin permiso:
> - Un dominio **tuyo** (el de tu portafolio, tu organización con autorización escrita).
> - Un dominio de demostración: `zonetransfer.me`, `scanme.nmap.org`, `hackthissite.org`.
> - El dominio que te asigne el instructor.

---

## 🏢 Escenario

Una organización te contrata para la **fase de reconocimiento** previa a un pentest. Aún no autorizan tocar la infraestructura: solo quieren saber **qué expone públicamente**. Tu informe decidirá el alcance de las fases activas.

---

## 📝 Entregables

### Incremento 1: recolección (18 pts)

Un documento `recoleccion.md` con, **para cada dato, la fuente y el comando o servicio** que lo obtuvo:

1. **Dominios y DNS**: whois, registros A/MX/NS/TXT, proveedor de correo y de DNS.
2. **Subdominios**: al menos por Certificate Transparency (crt.sh); añade otra fuente pasiva.
3. **Tecnologías**: servidor web, CMS/framework y versiones si se conocen.
4. **Servicios expuestos**: lo que muestre Shodan o Censys para sus IP.
5. **Personas y correos**: formato de correo deducido (si aplica y es un dominio con presencia).
6. **Historia**: al menos un hallazgo de Wayback Machine o de certificados antiguos.

### Incremento 2: análisis e informe (12 pts)

Un `informe-osint.md` con:

1. **Resumen ejecutivo** (máx. 150 palabras, sin tecnicismos): qué expone el objetivo y qué riesgo implica.
2. **Superficie de ataque**: diagrama o lista del mapa (dominios → IPs → servicios).
3. **Hallazgos priorizados**: cada uno con qué es, por qué importa y qué recomendarías. Ejemplo: «AXFR habilitado en ns1: expone todos los subdominios internos».
4. **Recomendaciones de reducción de exposición**: qué debería ocultar o cerrar la organización.
5. **Alcance sugerido para la fase activa**: por dónde empezaría el pentest y por qué.

---

## 🎓 Criterios de evaluación

| Criterio | Puntos | Se verifica |
| --- | --- | --- |
| Recolección con fuente por dato | 10 | Cada dato dice **cómo** se obtuvo |
| Cobertura (DNS, subdominios, tecnología, servicios, historia) | 8 | No falta ninguna categoría aplicable |
| Resumen ejecutivo claro | 4 | Lo entiende alguien no técnico |
| Hallazgos priorizados y recomendaciones | 6 | Riesgo justificado, no solo lista |
| Rigor ético (solo pasivo, objetivo autorizado) | 2 | Ninguna técnica activa; objetivo válido |

> En la jornada nocturna hay un solo incremento (30 pts) con los mismos criterios.

---

## 📌 Reglas

- **Todo pasivo.** Si una técnica envía paquetes al objetivo (nmap, fuerza bruta de subdominios, `whatweb` directo), **no** va en este proyecto: es de la semana 06.
- Sin datos personales reales de terceros en el informe. Si aparecen, anonimízalos.
- En la sustentación mostrarás **en vivo** cómo obtuviste un dato.

[← Ejercicios](../2-ejercicios/04-shodan-wayback.md) · [Semana](../README.md)