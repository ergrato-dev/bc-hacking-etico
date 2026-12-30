# 🏋️ Ejercicio 04: Defender una app con LLM

**Tiempo:** 50 min · **Blanco:** tu app con LLM de laboratorio

---

## 🎯 Objetivo

Aplicar defensas por capas y volver a probar.

## Paso 1: Quita los secretos del prompt

Saca la «clave secreta» del prompt del sistema; guárdala fuera del alcance del modelo.

**Responde:**
- ¿Sigue siendo posible filtrar algo con la fuga del prompt? ¿Qué cambió el impacto?

## Paso 2: Valida la salida

Escapa la salida antes de renderizarla (anti LLM05).

**Responde:**
- ¿Se frenó el XSS del ejercicio 03?

## Paso 3: Reduce la agencia

Quita herramientas innecesarias; pon aprobación humana en la acción sensible.

**Responde:**
- ¿Qué impacto tiene ahora una inyección que secuestre un agente?

## Paso 4: Guardrails (concepto)

Investiga filtros de entrada/salida (detección de inyecciones).

**Responde:**
- ¿Por qué los guardrails **reducen** pero no **eliminan** el riesgo?

## Paso 5: Arquitectura

**Responde:**
- Explica por qué «limitar lo que el modelo puede hacer» es mejor defensa que «un prompt perfecto».

---

## ✅ Al terminar

- [ ] Quité secretos del prompt
- [ ] Validé la salida
- [ ] Reduje la agencia y entiendo los guardrails

[← Salida y agencia](03-salida-agencia.md) · [Proyecto →](../3-proyecto/proyecto-pentest-llm.md)