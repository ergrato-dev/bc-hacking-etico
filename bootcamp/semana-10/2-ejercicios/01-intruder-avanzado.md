# 🏋️ Ejercicio 01: Intruder a fondo

**Tiempo:** 60 min · **Blanco:** DVWA / Juice Shop local o PortSwigger Academy

> ⚖️ Solo aplicaciones que tú levantes o laboratorios autorizados.

---

## 🎯 Objetivo

Usar los cuatro tipos de ataque de Intruder y extraer datos de las respuestas.

## Paso 1: Sniper (fuzzing de un parámetro)

Captura una búsqueda en Juice Shop, mándala a Intruder, marca **una** posición y usa una lista de payloads de prueba (comillas, etiquetas).

**Responde:**
- ¿Qué payload provocó una respuesta distinta (error, tamaño)?

## Paso 2: Cluster bomb (usuario × contraseña)

En DVWA Brute Force, marca `username` y `password` como dos posiciones, tipo **Cluster bomb**, con una lista corta de usuarios y otra de contraseñas.

**Responde:**
- ¿Cuántas peticiones generó (usuarios × contraseñas)? ¿Cuál acertó?

## Paso 3: Pitchfork (parejas)

Con una lista de pares usuario:contraseña filtrados, usa **Pitchfork** (una lista por posición, en paralelo).

**Responde:**
- ¿En qué se diferencia el número de peticiones frente a cluster bomb?

## Paso 4: Grep - Extract (enumeración)

En una petición con `id=§1§`, configura **Grep - Extract** para sacar el nombre de usuario de cada respuesta y recorre `1..20`.

**Responde:**
- ¿Pudiste listar los nombres sin abrir cada respuesta?

## Paso 5: Turbo Intruder

Instala **Turbo Intruder** (BApp Store) y repite el paso 2 con su script de ejemplo.

**Responde:**
- ¿Cuánto más rápido fue que el Intruder Community?

---

## ✅ Al terminar

- [ ] Usé sniper, cluster bomb y pitchfork
- [ ] Extraje datos con grep-extract
- [ ] Comparé velocidad con Turbo Intruder

[← Teoría](../1-teoria/04-automatizacion-macros.md) · [Siguiente: Collaborator →](02-collaborator.md)