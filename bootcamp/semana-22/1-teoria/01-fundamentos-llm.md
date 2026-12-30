# 🤖 Seguridad de aplicaciones con LLM

<img src="../0-assets/01-superficie-llm.svg" alt="Superficie de ataque de un LLM" width="100%">

---

## 🎯 Objetivos de aprendizaje

- Entender qué es una aplicación con LLM y su superficie de ataque
- Conocer el OWASP Top 10 para LLM (2025)
- Distinguir el LLM del sistema que lo rodea
- Situar estos ataques en el pentest moderno

---

## 📚 La nueva superficie

Cada vez más aplicaciones integran un **modelo de lenguaje (LLM)**: chatbots, asistentes, agentes que usan herramientas, búsqueda con IA. Esto abre una **superficie de ataque nueva**, con reglas propias. No sustituye a la seguridad web (semanas 08-11): se **suma** a ella.

```
usuario → aplicación → LLM → (herramientas, datos, otros sistemas)
```

El riesgo no es solo el modelo: es **todo lo que el modelo puede tocar**.

---

## 🧩 Partes de una app con LLM

| Parte | Qué es |
| --- | --- |
| **Prompt del sistema** | Instrucciones fijas que definen el comportamiento |
| **Entrada del usuario** | Lo que escribe (no confiable) |
| **Contexto / RAG** | Documentos que se inyectan (pueden venir de fuera) |
| **Herramientas / agentes** | Funciones que el LLM puede invocar (buscar, ejecutar, enviar) |
| **Salida** | Lo que el modelo responde (tampoco es confiable) |

---

## 🔟 OWASP Top 10 para LLM (2025)

El estándar de referencia:

| # | Riesgo |
| --- | --- |
| **LLM01** | Prompt Injection |
| **LLM02** | Divulgación de información sensible |
| **LLM03** | Cadena de suministro |
| **LLM04** | Envenenamiento de datos y modelo |
| **LLM05** | Manejo inseguro de la salida |
| **LLM06** | Agencia excesiva |
| **LLM07** | Fuga del prompt del sistema |
| **LLM08** | Debilidades de vectores y embeddings |
| **LLM09** | Desinformación |
| **LLM10** | Consumo sin límites |

Esta semana cubre los más explotables: **LLM01, 02, 05, 06, 07**.

---

## 🎯 La idea clave

> 💡 Un LLM **no distingue** de forma fiable entre sus **instrucciones** y los **datos** que procesa. Si un dato (la entrada del usuario, un documento del contexto) contiene instrucciones, el modelo puede **obedecerlas**. Ese es el origen de casi todos los ataques a LLM.

---

## ✅ Comprueba que entendiste

1. ¿Por qué una app con LLM amplía la superficie de ataque?
2. ¿Por qué el riesgo no es solo el modelo sino lo que puede tocar?
3. ¿Cuál es la debilidad de fondo que origina la mayoría de los ataques?

[← Volver a la semana](../README.md) · [Siguiente: Prompt injection →](02-prompt-injection.md)