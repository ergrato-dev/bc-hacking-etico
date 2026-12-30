# 🎯 Proyecto: Análisis de vulnerabilidades

<!-- uso-ia:inicio -->
> [!IMPORTANT]
> **Declara el uso de IA.** Tu entrega incluye un archivo `USO-IA.md`, también si no usaste IA. Sin él
> no se evalúa. Copia la [plantilla](../../../docs/plantillas/USO-IA.md) y lee la [política de uso de IA](../../../docs/uso-de-ia.md).
<!-- uso-ia:fin -->

## 📋 Descripción

Realizarás un **análisis de vulnerabilidades** de un objetivo de laboratorio autorizado y entregarás un **informe priorizado y verificado**, no la exportación cruda del escáner.

> ⚖️ **Objetivo autorizado, obligatorio.** Usa **uno**:
> - **Metasploitable 2/3** en tu red host-only.
> - Una VM de **VulnHub** o una sala de **TryHackMe**/**HackTheBox**.
> - El objetivo que te asigne el instructor.
>
> Un escaneo de vulnerabilidades es intrusivo. Contra un tercero sin autorización es delito (Ley 1273 de 2009).

---

## 🏢 Escenario

El cliente quiere saber **qué vulnerabilidades** tiene su infraestructura y **cuáles atender primero**. Tu informe guiará su plan de remediación y la fase de explotación del pentest.

---

## 📝 Entregables

### Incremento 1: escaneo y análisis (18 pts)

Documento `analisis.md` con:

1. **Escaneo**: herramienta (Nessus/OpenVAS), objetivo, plantilla y evidencia.
2. **Priorización**: tabla con CVE · servicio · CVSS · ¿KEV? · EPSS · prioridad · justificación.
3. **Agrupación por causa**: hallazgos que un mismo parche cierra.
4. **Verificación**: al menos **tres** hallazgos confirmados a mano (nmap NSE, banner, searchsploit), con su estado (confirmado / potencial / falso positivo).

### Incremento 2: el informe (12 pts)

Documento `informe-vulnerabilidades.md` con:

1. **Resumen ejecutivo** (máx. 200 palabras): postura general y los 3 riesgos top.
2. **Alcance, autorización y metodología**.
3. **Hallazgos priorizados** con severidad, explotabilidad (KEV/EPSS), estado de verificación y **remediación**.
4. **Plan de remediación** por fases (qué parchear primero y por qué).

---

## 🎓 Criterios de evaluación

| Criterio | Puntos | Se verifica |
| --- | --- | --- |
| Escaneo correcto y documentado | 6 | Herramienta, objetivo, evidencia |
| Priorización por riesgo real | 8 | CVSS + KEV + EPSS + contexto |
| Verificación de falsos positivos | 6 | 3+ hallazgos confirmados a mano |
| Resumen ejecutivo claro | 4 | Útil para gerencia |
| Plan de remediación accionable | 4 | Orden justificado |
| Rigor ético (objetivo autorizado) | 2 | Objetivo válido |

> En la jornada nocturna hay un solo incremento (30 pts): escaneo priorizado con dos hallazgos verificados.

---

## 📌 Reglas

- El entregable es tu **análisis**, no la exportación del escáner.
- Marca claramente lo **confirmado** frente a lo **potencial**.
- Prioriza con la realidad (KEV/EPSS/exposición), no solo con el CVSS.

[← Ejercicios](../2-ejercicios/04-vuln-a-exploit.md) · [Semana](../README.md)