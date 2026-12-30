# 🏋️ Ejercicio 03: Cross-Site Scripting

**Tiempo:** 55 min · **Blanco:** DVWA o Juice Shop

---

## 🎯 Objetivo

Explotar XSS reflejado y almacenado, y entender su impacto.

## Paso 1: XSS reflejado

En DVWA (Low) → **XSS (Reflected)**, en el campo de nombre:

```html
<script>alert(document.domain)</script>
```

**Responde:**
- ¿Se ejecutó el `alert`? ¿Qué mostró?
- ¿Dónde aparece tu payload en el HTML de la respuesta (míralo en Burp)?

## Paso 2: XSS almacenado

En **XSS (Stored)**, deja un mensaje con:

```html
<script>alert('almacenado')</script>
```

Recarga la página (o ábrela en otra pestaña).

**Responde:**
- ¿Se ejecuta cada vez que cargas la página? ¿Por qué es peor que el reflejado?

## Paso 3: El impacto (prueba de concepto controlada)

**Solo en tu laboratorio local**, demuestra el robo de cookie:

```html
<script>document.title=document.cookie</script>
```

**Responde:**
- ¿Pudiste leer la cookie? Si tuviera `HttpOnly`, ¿qué cambiaría?

## Paso 4: DOM XSS (Juice Shop)

En Juice Shop, prueba la barra de búsqueda con un payload de imagen:

```html
<img src=x onerror=alert(1)>
```

**Responde:**
- ¿Funcionó? ¿Por qué `<img onerror>` a veces pasa donde `<script>` no?

## Paso 5: La defensa

Sube DVWA a **Impossible**.

**Responde:**
- ¿Qué hace la app ahora con tu payload? (pista: codificación de salida / escape de HTML).

---

## ✅ Al terminar

- [ ] Ejecuté XSS reflejado y almacenado
- [ ] Entiendo el impacto (robo de sesión) y el papel de HttpOnly
- [ ] Vi cómo el escape de salida lo mitiga

[← Inyección SQL](02-inyeccion-sql.md) · [Siguiente: Fallos de autenticación →](04-ataque-login.md)