# 🤖 Semana 22: Aplicaciones con LLM

<img src="0-assets/01-superficie-llm.svg" alt="Superficie de ataque de un LLM" width="100%">

## Fase: Operaciones Avanzadas (Semana 22)

---

## 🎯 Objetivos

Al finalizar esta semana, serás capaz de:

- ✅ Entender la superficie de ataque de una app con LLM
- ✅ Conocer el OWASP Top 10 para LLM (2025)
- ✅ Ejecutar prompt injection directa e indirecta y fuga del prompt
- ✅ Explotar salida insegura y agencia excesiva
- ✅ Defender por capas y priorizar la arquitectura

---

## 📚 Contenido

### 1. Teoría (3 h)

| Archivo | Tema | Duración |
| --- | --- | --- |
| [01-fundamentos-llm.md](1-teoria/01-fundamentos-llm.md) | Seguridad de aplicaciones con LLM | 45 min |
| [02-prompt-injection.md](1-teoria/02-prompt-injection.md) | Prompt injection y fuga del prompt | 45 min |
| [03-salida-agencia.md](1-teoria/03-salida-agencia.md) | Manejo de la salida y agencia excesiva | 45 min |
| [04-datos-modelo-defensa.md](1-teoria/04-datos-modelo-defensa.md) | Datos, modelo y defensa | 45 min |

### 2. Ejercicios (3,7 h)

| Archivo | Práctica | Duración |
| --- | --- | --- |
| [01-prompt-injection.md](2-ejercicios/01-prompt-injection.md) | Prompt injection | 55 min |
| [02-fuga-indirecta.md](2-ejercicios/02-fuga-indirecta.md) | Fuga del prompt e indirecta | 60 min |
| [03-salida-agencia.md](2-ejercicios/03-salida-agencia.md) | Salida insegura y agencia | 55 min |
| [04-defensa.md](2-ejercicios/04-defensa.md) | Defender una app con LLM | 50 min |

### 3. Proyecto (3,5 h)

| Archivo | Descripción |
| --- | --- |
| [proyecto-pentest-llm.md](3-proyecto/proyecto-pentest-llm.md) | Pentest de una app con LLM con informe de riesgos OWASP LLM |

### 4. Recursos y glosario

- [📖 Lecturas](4-recursos/01-lecturas.md)
- [📺 Documentación oficial](4-recursos/02-videos.md)
- [🛠️ Herramientas](4-recursos/03-herramientas.md)
- [📓 Glosario](5-glosario/glosario-llm.md): de aquí salen las preguntas del quiz de la siguiente clase

---

## ⏱️ Tiempo estimado

| Actividad | Tiempo |
| --- | --- |
| Teoría | 3,0 h |
| Ejercicios | 3,7 h |
| Proyecto | 3,5 h |
| **Total** | **10 h** |

---

## 📌 Prerrequisitos

- ✅ Semana 21 (Contenedores y nube) completada
- ✅ Semanas 08-11 (web) como base (XSS, SSRF)
- ✅ Acceso a Gandalf o una app con LLM de laboratorio

---

## ⚠️ Nota ética y legal

Los ataques a aplicaciones con LLM se practican solo en entornos legales (Gandalf) o apps propias de laboratorio. No ataques servicios de IA de terceros sin autorización escrita: hacerlo sin contrato es delito (Ley 1273 de 2009). Reporta el impacto real (extracción del prompt con secretos, secuestro de un agente, fuga de datos), no anécdotas sin consecuencia. Si extraes datos sensibles o un prompt con secretos, trátalos como información confidencial y no los expongas en el informe. La inyección de prompt no se elimina del todo: la defensa honesta es de arquitectura, limitar lo que el modelo puede hacer.

---

## 🔗 Navegación

| ← Anterior | Siguiente → |
| --- | --- |
| [Semana 21: Contenedores y Nube](../semana-21/README.md) | [Semana 23: Reporte Profesional](../semana-23/README.md) |

<p align="center"><em>Semana 22 de 24 • Aplicaciones con LLM</em></p>
