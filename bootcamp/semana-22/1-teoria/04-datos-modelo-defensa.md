# 🛡️ Datos, modelo y defensa

<img src="../0-assets/04-defensa-llm.svg" alt="Defensa de aplicaciones con LLM" width="100%">

---

## 🎯 Objetivos de aprendizaje

- Conocer los riesgos de datos y modelo (LLM02, 03, 04, 10)
- Entender las defensas por capas
- Saber cómo probar una app con LLM
- Preparar el informe

---

## 📚 Los otros riesgos

| Riesgo | Qué es | Ejemplo |
| --- | --- | --- |
| **LLM02 Info sensible** | El modelo revela datos privados | Datos de otros usuarios, del entrenamiento |
| **LLM03 Cadena de suministro** | Modelos o datasets comprometidos | Un modelo de origen dudoso (semana 12) |
| **LLM04 Envenenamiento** | Datos de entrenamiento manipulados | Backdoor en el modelo |
| **LLM10 Consumo sin límites** | Uso que agota recursos o dispara costes | Prompts caros en bucle (DoS económico) |

**LLM02** es muy común: el modelo, con una inyección, suelta información del contexto que no debería (datos de otros, del prompt, de documentos internos).

---

## 🧱 Defensa por capas

No hay una sola defensa; se combinan:

| Capa | Defensa |
| --- | --- |
| **Entrada** | Filtrar y detectar inyecciones (guardrails) |
| **Prompt** | Sin secretos; separar instrucciones de datos; delimitadores |
| **Salida** | Validar y escapar antes de usarla (anti LLM05) |
| **Agencia** | Mínimas herramientas y permisos; humano en el bucle (anti LLM06) |
| **Datos** | Aislar el contexto por usuario (anti LLM02) |
| **Recursos** | Límites de tasa y de coste (anti LLM10) |
| **Supply chain** | Modelos y datasets de origen confiable (anti LLM03/04) |

> 💡 La defensa más robusta no es «mejor prompt», sino **arquitectura**: asumir que el modelo puede ser secuestrado y **limitar el daño** que podría causar.

---

## 🧪 Cómo probar una app con LLM

En un pentest:

1. **Mapear**: ¿qué herramientas tiene?, ¿qué datos toca?, ¿de dónde viene su contexto?
2. **Inyección directa**: jailbreaks, fuga del prompt.
3. **Inyección indirecta**: plantar instrucciones en datos que el modelo leerá (RAG, web, correo).
4. **Salida**: ¿provoca XSS/SSRF/SQLi en el componente siguiente?
5. **Agencia**: ¿se puede secuestrar una herramienta?, ¿con qué impacto?
6. **Datos**: ¿filtra información de otros usuarios o del sistema?

Hay entornos de práctica legales (como **Gandalf**, de Lakera) para la inyección.

---

## 📝 Hacia el informe

Cada hallazgo con su riesgo OWASP LLM, severidad **CVSS v4.0** e **impacto real** (no «el chatbot dijo una grosería», sino «se extrajo el prompt con una clave», «el agente envió datos a un tercero»).

---

## 🔗 Cierre

```
22 Apps con LLM → la superficie más nueva
23 Reporte → comunicar todo el pentest con valor
24 Pentest integrador → juntarlo todo
```

---

## ✅ Comprueba que entendiste

1. ¿Por qué LLM02 (info sensible) es tan común con una inyección?
2. ¿Por qué la mejor defensa es arquitectura y no «mejor prompt»?
3. Nombra tres pasos para probar una app con LLM.

[← Salida y agencia](03-salida-agencia.md) · [Ejercicios →](../2-ejercicios/01-prompt-injection.md)