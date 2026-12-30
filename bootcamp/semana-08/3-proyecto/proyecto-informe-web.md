# 🎯 Proyecto: Informe de hallazgos de seguridad web

<!-- uso-ia:inicio -->
> [!IMPORTANT]
> **Declara el uso de IA.** Tu entrega incluye un archivo `USO-IA.md`, también si no usaste IA. Sin él
> no se evalúa. Copia la [plantilla](../../../docs/plantillas/USO-IA.md) y lee la [política de uso de IA](../../../docs/uso-de-ia.md).
<!-- uso-ia:fin -->

## 📋 Descripción

A partir de esta semana, tus proyectos se entregan en **formato de informe profesional**, como el de un pentest real. Auditarás una aplicación web vulnerable autorizada y entregarás un **informe de hallazgos** con evidencia, severidad y remediación.

> ⚖️ **Aplicación autorizada, obligatorio.** Usa **una**:
> - **OWASP Juice Shop** o **DVWA** en tu propia máquina (Docker).
> - **PortSwigger Web Security Academy** (laboratorios gratuitos y legales de los creadores de Burp).
> - Una sala de **TryHackMe**/**HackTheBox**.
>
> Probar una aplicación de terceros sin autorización escrita es delito (Ley 1273 de 2009).

---

## 🏢 Escenario

El cliente te contrató para una **auditoría web**. Debes encontrar y reportar vulnerabilidades, demostrando cada una con evidencia reproducible y proponiendo la corrección. El informe lo leerán tanto gerencia (resumen ejecutivo) como el equipo de desarrollo (detalle técnico).

---

## 📝 Entregables

### Incremento 1: pruebas y evidencia (18 pts)

Encuentra y documenta **al menos tres** vulnerabilidades de categorías distintas (por ejemplo: una inyección SQL, un XSS y un fallo de autenticación). Por cada una, un bloque con:

1. **Pasos para reproducir**: petición, payload, capturas de Burp.
2. **Prueba de concepto**: qué lograste (datos extraídos, sesión robada en laboratorio, login saltado).
3. **Evidencia**: capturas o salida de la herramienta.

### Incremento 2: el informe (12 pts)

Documento `informe-web.md` con la estructura de un pentest:

1. **Resumen ejecutivo** (máx. 200 palabras): qué se probó, cuántos hallazgos y su gravedad, en lenguaje no técnico.
2. **Alcance y metodología**: qué app, qué autorización, qué cubriste.
3. **Hallazgos**, cada uno con:
   - Título y categoría **OWASP Top 10:2025** (A05 Injection, A07 Authentication Failures...).
   - **Severidad CVSS** (usa la calculadora v4.0) con su vector.
   - Descripción, impacto, reproducción y **remediación** concreta.
4. **Conclusiones y recomendaciones** priorizadas.

---

## 🎓 Criterios de evaluación

| Criterio | Puntos | Se verifica |
| --- | --- | --- |
| Tres+ vulnerabilidades de categorías distintas | 8 | Reproducibles con evidencia |
| Explotación demostrada (PoC) | 6 | No solo «existe», sino el impacto |
| Mapeo a OWASP Top 10:2025 y CVSS | 6 | Categoría y vector correctos |
| Resumen ejecutivo claro | 4 | Lo entiende gerencia |
| Remediación concreta por hallazgo | 4 | Accionable por desarrollo |
| Rigor ético (app autorizada) | 2 | Objetivo válido |

> En la jornada nocturna hay un solo incremento (30 pts): dos vulnerabilidades bien reportadas en vez de tres.

---

## 📌 Reglas

- Cada hallazgo debe ser **reproducible** con tus pasos.
- La prueba de concepto se limita a demostrar; no destruyas datos ni ataques sesiones reales.
- Usa la calculadora **CVSS v4.0** oficial para la severidad.

[← Ejercicios](../2-ejercicios/04-ataque-login.md) · [Semana](../README.md)