# 🏋️ Ejercicio 04: Automatización con macros y sesiones

**Tiempo:** 55 min · **Blanco:** DVWA / Juice Shop local

---

## 🎯 Objetivo

Automatizar tráfico con match & replace, macros y session handling.

## Paso 1: Match & replace

En **Proxy → Options → Match and Replace**, crea una regla que cambie un valor en cada petición (por ejemplo, forzar un `User-Agent`).

**Responde:**
- ¿Se aplicó la regla a todas las peticiones sin tocarlas una a una?
- Da un uso **ofensivo** de match & replace.

## Paso 2: Graba una macro de login

En **Project options → Sessions → Macros → Add**, graba la petición de login de DVWA.

**Responde:**
- ¿Qué peticiones incluiste en la macro?

## Paso 3: Session handling rule

Crea una regla que, al detectar que la sesión caducó, ejecute la macro de login.

**Responde:**
- ¿A qué herramientas (Intruder, Repeater) la asociaste?

## Paso 4: Pruébalo

Lanza una fuerza bruta larga con Intruder y deja que la sesión caduque.

**Responde:**
- ¿La regla reinició la sesión sola? ¿Siguieron funcionando las peticiones?

## Paso 5: El flujo

**Responde:**
- Describe en cinco pasos tu flujo de Burp para auditar una app autenticada.

---

## ✅ Al terminar

- [ ] Creé una regla de match & replace
- [ ] Grabé una macro de login
- [ ] Mantuve la sesión viva con una session handling rule

[← Extensiones](03-extensiones.md) · [Proyecto →](../3-proyecto/proyecto-auditoria-burp.md)