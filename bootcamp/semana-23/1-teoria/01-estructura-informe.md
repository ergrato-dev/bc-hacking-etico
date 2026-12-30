# 📝 El informe de pentest

<img src="../0-assets/01-estructura-informe.svg" alt="Estructura de un informe" width="100%">

---

## 🎯 Objetivos de aprendizaje

- Entender por qué el informe es el entregable real
- Conocer la estructura de un informe profesional
- Distinguir el resumen ejecutivo del detalle técnico
- Escribir para dos audiencias

---

## 📚 El informe es el producto

Durante todo el bootcamp practicaste el informe en cada proyecto (desde la semana 08). Ahora lo formalizas. **Un pentest sin informe no vale nada**: el cliente no paga por que «entres», sino por **saber qué arreglar**. El informe es el entregable real.

> 💡 Un hallazgo brillante que el cliente no entiende ni puede corregir es un hallazgo perdido. La habilidad de **comunicar** vale tanto como la de explotar.

---

## 🧱 Estructura estándar

| Sección | Para quién | Qué contiene |
| --- | --- | --- |
| **Resumen ejecutivo** | Dirección | El riesgo en lenguaje de negocio, sin tecnicismos |
| **Alcance y metodología** | Todos | Qué se probó, cómo, cuándo, con qué autorización |
| **Resumen de hallazgos** | Todos | Tabla de hallazgos por severidad |
| **Hallazgos detallados** | Técnicos | Cada uno: descripción, evidencia, impacto, CVSS, remediación |
| **Conclusiones** | Dirección | Postura general y prioridades |
| **Anexos** | Técnicos | Comandos, capturas, referencias |

---

## 👔 Resumen ejecutivo

Lo lee quien **decide y paga**, no un técnico. Responde:

- ¿Qué tan expuesta está la organización? (una frase)
- ¿Qué es lo **más grave** y qué podría pasar en términos de negocio?
- ¿Qué hay que hacer **primero**?

Sin jerga, sin `nmap`, sin CVE. «Un atacante con acceso a la red interna podría llegar a controlar todos los equipos en un día» dice más que cualquier comando.

---

## 🔧 Hallazgo detallado

Lo lee quien **arregla**. Cada hallazgo:

```
Título claro (qué es)
Severidad (CVSS v4.0) + puntuación
Descripción (qué es la vulnerabilidad)
Evidencia (cómo se demostró: comandos, capturas)
Impacto (qué permite a un atacante)
Remediación (cómo arreglarlo, concreto y accionable)
Referencias (CWE, OWASP, CVE)
```

---

## 🎯 Escribir para dos audiencias

El mismo informe habla a **dirección** (resumen ejecutivo) y a **técnicos** (detalle). Es una habilidad: traducir un pass-the-hash a «un atacante reutilizaría una contraseña robada para saltar entre equipos» para unos, y dar el comando exacto para otros.

---

## ✅ Comprueba que entendiste

1. ¿Por qué el informe es el entregable real de un pentest?
2. ¿Qué diferencia el resumen ejecutivo del hallazgo detallado?
3. ¿Qué debe responder el resumen ejecutivo?

[← Volver a la semana](../README.md) · [Siguiente: Severidad y priorización →](02-severidad-priorizacion.md)