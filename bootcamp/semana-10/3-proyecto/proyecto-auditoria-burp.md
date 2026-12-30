# 🎯 Proyecto: Auditoría web con el flujo avanzado de Burp

<!-- uso-ia:inicio -->
> [!IMPORTANT]
> **Declara el uso de IA.** Tu entrega incluye un archivo `USO-IA.md`, también si no usaste IA. Sin él
> no se evalúa. Copia la [plantilla](../../../docs/plantillas/USO-IA.md) y lee la [política de uso de IA](../../../docs/uso-de-ia.md).
<!-- uso-ia:fin -->

## 📋 Descripción

Auditarás una aplicación web vulnerable autorizada usando el **flujo avanzado de Burp Suite** (extensiones, Intruder, canal OOB, automatización) y entregarás un **informe profesional** de hallazgos.

> ⚖️ **Aplicación autorizada, obligatorio.** Usa **una**:
> - **OWASP Juice Shop** (en tu máquina).
> - Laboratorios de **PortSwigger Web Security Academy** (ideales para OOB y extensiones).
> - Una sala web de **TryHackMe**/**HackTheBox**.
>
> Probar una web ajena sin autorización escrita es delito (Ley 1273 de 2009).

---

## 🏢 Escenario

El cliente ya tuvo una auditoría básica (semanas 08-09) y ahora quiere una **revisión profunda** que use enumeración de parámetros ocultos, pruebas de control de acceso a escala y detección de vulnerabilidades ciegas.

---

## 📝 Entregables

### Incremento 1: auditoría con el arsenal (18 pts)

Documento `auditoria.md` que demuestre el uso de **al menos tres** técnicas avanzadas, cada una con evidencia:

1. **Intruder** (sniper/cluster bomb/pitchfork) o **Turbo Intruder**: un ataque a escala con grep-extract.
2. **Autorize** o prueba sistemática de **control de acceso**: hallazgos de IDOR/escalada.
3. **Param Miner**: parámetros o cabeceras ocultos encontrados.
4. (Si aplica) **JWT Editor**: manipulación de token.
5. (Si aplica) **Collaborator/interactsh**: una vulnerabilidad ciega confirmada OOB.

### Incremento 2: el informe (12 pts)

Documento `informe-auditoria.md` con la estructura de pentest:

1. **Resumen ejecutivo** (máx. 200 palabras).
2. **Alcance, autorización y herramientas** usadas (y por qué).
3. **Hallazgos**: cada uno con categoría **OWASP Top 10:2025**, **CVSS v4.0**, reproducción, evidencia y remediación.
4. **Nota sobre automatización**: qué automatizaste y cómo (macros, session handling) y qué te ahorró.

---

## 🎓 Criterios de evaluación

| Criterio | Puntos | Se verifica |
| --- | --- | --- |
| Tres+ técnicas avanzadas con evidencia | 8 | Intruder, Autorize, Param Miner, OOB... |
| Hallazgos reproducibles y mapeados | 6 | OWASP + CVSS correctos |
| Uso real de la automatización | 4 | Macro/session handling o Turbo/grep-extract |
| Calidad del informe | 6 | Ejecutivo + técnico |
| Remediación concreta | 4 | Accionable |
| Rigor ético (app autorizada) | 2 | Objetivo válido |

> En la jornada nocturna hay un solo incremento (30 pts): dos técnicas avanzadas bien documentadas.

---

## 📌 Reglas

- Las técnicas automatizadas pueden ser ruidosas: controla el ritmo (reglas de compromiso).
- Interacciones OOB **solo** hacia tu propio canal y contra el objetivo autorizado.
- Severidad con la calculadora **CVSS v4.0** oficial.

[← Ejercicios](../2-ejercicios/04-automatizacion.md) · [Semana](../README.md)