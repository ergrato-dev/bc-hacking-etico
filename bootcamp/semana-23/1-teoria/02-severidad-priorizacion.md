# 📊 Severidad, riesgo y priorización

<img src="../0-assets/02-cvss.svg" alt="Severidad y priorización" width="100%">

---

## 🎯 Objetivos de aprendizaje

- Calcular severidad con CVSS v4.0
- Distinguir severidad de riesgo
- Priorizar hallazgos por riesgo y esfuerzo
- Escribir remediaciones accionables

---

## 📚 CVSS: lenguaje común de severidad

**CVSS v4.0** (Common Vulnerability Scoring System) da una puntuación de 0 a 10 y una categoría. Lo usaste desde la semana 08; aquí lo consolidas:

| Puntuación | Severidad |
| --- | --- |
| 9.0 - 10.0 | Crítica |
| 7.0 - 8.9 | Alta |
| 4.0 - 6.9 | Media |
| 0.1 - 3.9 | Baja |

Usa siempre la **calculadora oficial** de FIRST y documenta el **vector** (la cadena de métricas), para que el cliente pueda reproducir la puntuación.

---

## ⚖️ Severidad no es riesgo

| | |
| --- | --- |
| **Severidad (CVSS)** | Qué tan grave es la vulnerabilidad **en abstracto** |
| **Riesgo** | Severidad **×** probabilidad **×** contexto del negocio |

Una vulnerabilidad «crítica» en un sistema de pruebas sin datos vale menos que una «media» en el servidor de facturación. El informe profesional **ajusta** la severidad al **contexto** del cliente y lo explica.

---

## 🎯 Priorizar

El cliente no puede arreglar todo a la vez. Ordena por **riesgo y esfuerzo**:

```
Alto impacto + bajo esfuerzo  → primero (victorias rápidas)
Alto impacto + alto esfuerzo  → planificar
Bajo impacto + bajo esfuerzo  → cuando se pueda
Bajo impacto + alto esfuerzo  → quizá nunca
```

Un buen informe no solo lista: **recomienda un orden**.

---

## 🔧 Remediación accionable

Una remediación útil es **concreta**:

| ❌ Vago | ✅ Accionable |
| --- | --- |
| «Mejorar la seguridad de contraseñas» | «Exigir 14+ caracteres y MFA; migrar a Argon2» |
| «Parchear el sistema» | «Actualizar OpenSSH a 9.x; aplicar el parche de CVE-XXXX» |
| «Revisar permisos» | «Quitar a 12 usuarios del grupo Domain Admins (listados en el anexo)» |

El cliente debe poder **actuar** sin tener que investigar más.

---

## ✅ Comprueba que entendiste

1. ¿Qué diferencia la severidad del riesgo?
2. ¿Por qué una «crítica» puede importar menos que una «media»?
3. ¿Qué hace que una remediación sea accionable?

[← Estructura del informe](01-estructura-informe.md) · [Siguiente: Aspectos legales →](03-aspectos-legales.md)