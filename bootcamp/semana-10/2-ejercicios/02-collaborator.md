# 🏋️ Ejercicio 02: Vulnerabilidades fuera de banda

**Tiempo:** 55 min · **Blanco:** PortSwigger Academy (labs OOB) o interactsh local

> ⚖️ Las interacciones OOB solo contra laboratorios autorizados. No apuntes dominios de terceros a tu servidor.

---

## 🎯 Objetivo

Detectar una vulnerabilidad ciega con un canal fuera de banda.

## Paso 1: Prepara un canal OOB

Opción A (Burp Pro): pestaña **Collaborator** → *Copy to clipboard*.

Opción B (gratis): instala **interactsh-client** o usa **webhook.site** y copia tu URL única.

```bash
# interactsh (ProjectDiscovery)
interactsh-client
# te da un dominio como: abc.oast.pro
```

## Paso 2: SSRF ciego (PortSwigger Academy)

Abre el lab *Blind SSRF with out-of-band detection*. Inyecta tu dominio OOB en la cabecera `Referer` o el parámetro vulnerable.

**Responde:**
- ¿Recibiste una interacción DNS o HTTP? ¿Desde qué IP?
- ¿Por qué esto confirma el SSRF aunque la respuesta no muestre nada?

## Paso 3: Inyección de comandos ciega (concepto)

Si un parámetro fuera vulnerable a inyección de comandos ciega:

```
; nslookup abc.oast.pro ;
```

**Responde:**
- ¿Qué verías en tu canal OOB si el servidor ejecuta el comando?

## Paso 4: Interpreta

**Responde:**
- ¿Qué tipos de interacción (DNS, HTTP, SMTP) distingue el canal y qué implica cada una?

---

## ✅ Al terminar

- [ ] Preparé un canal OOB (Collaborator o interactsh)
- [ ] Confirmé un SSRF ciego por una interacción
- [ ] Entiendo cómo lo ciego se vuelve visible fuera de banda

[← Intruder](01-intruder-avanzado.md) · [Siguiente: Extensiones →](03-extensiones.md)