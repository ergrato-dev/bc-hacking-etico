# 🎯 Proyecto: Informe de pentest profesional

<!-- uso-ia:inicio -->
> [!IMPORTANT]
> **Declara el uso de IA.** Tu entrega incluye un archivo `USO-IA.md`, también si no usaste IA. Sin él
> no se evalúa. Copia la [plantilla](../../../docs/plantillas/USO-IA.md) y lee la [política de uso de IA](../../../docs/uso-de-ia.md).
<!-- uso-ia:fin -->

## 📋 Descripción

Producirás un **informe de pentest profesional completo** a partir de uno de tus trabajos anteriores (o uno nuevo), con calidad de entrega a cliente: resumen ejecutivo, hallazgos con CVSS v4.0, priorización y marco legal.

> ⚖️ El informe documenta un pentest que hiciste en un **objetivo autorizado** (laboratorio, sala, VM propia). No incluyas datos reales de terceros ni objetivos no autorizados.

---

## 🏢 Escenario

El cliente espera un documento que su **dirección** entienda y que su **equipo técnico** pueda ejecutar. Tu informe debe servir a ambos y permitir **corregir**, no solo lucir hallazgos.

---

## 📝 Entregables

### Incremento 1: el informe (20 pts)

Documento `informe-pentest.md` (o PDF) con **todas** las secciones:

1. **Portada**: título, cliente (ficticio/laboratorio), fecha, autor, confidencialidad.
2. **Resumen ejecutivo** (máx. 300 palabras): sin jerga, orientado al negocio.
3. **Alcance, autorización y metodología**.
4. **Resumen de hallazgos**: tabla por severidad.
5. **Hallazgos detallados**: cada uno con descripción, evidencia, impacto, **CVSS v4.0 (con vector)** y **remediación accionable**.
6. **Priorización**: orden recomendado por riesgo/esfuerzo.
7. **Conclusiones** y **anexos**.

### Incremento 2: la defensa (10 pts)

Documento `defensa-legal-comunicacion.md` con:

1. **Marco legal**: qué artículos de la **Ley 1273 de 2009** aplicarían y el papel de la autorización.
2. **Reglas de compromiso**: las que regirían este pentest.
3. **Plan de comunicación**: cómo presentarías los resultados y gestionarías la reprueba.

---

## 🎓 Criterios de evaluación

| Criterio | Puntos | Se verifica |
| --- | --- | --- |
| Resumen ejecutivo sin jerga | 4 | Lo entendería un no técnico |
| Hallazgos completos con CVSS v4.0 | 6 | Estructura + vector + evidencia |
| Remediaciones accionables | 4 | Concretas, no vagas |
| Priorización razonada | 3 | Riesgo/esfuerzo, no solo CVSS |
| Marco legal y reglas de compromiso | 3 | Ley 1273, alcance, autorización |
| Comunicación y confidencialidad | 2 | Entrega segura, plan de presentación |
| Coherencia entre audiencias | 3 | Ejecutivo y técnico alineados |

> En la jornada nocturna hay un solo incremento (30 pts): informe completo con resumen ejecutivo, hallazgos con CVSS y priorización.

---

## 📌 Reglas

- Severidad con la **calculadora oficial CVSS v4.0** de FIRST, con el **vector** documentado.
- Remediaciones **accionables**: el cliente debe poder actuar sin investigar más.
- Trata el informe como **confidencial**: no expongas datos reales.

[← Ejercicios](../2-ejercicios/04-informe-completo.md) · [Semana](../README.md)