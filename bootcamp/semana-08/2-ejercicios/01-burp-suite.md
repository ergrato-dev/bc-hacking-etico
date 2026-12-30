# 🏋️ Ejercicio 01: Configurar y usar Burp Suite

**Tiempo:** 55 min · **Blanco:** OWASP Juice Shop / DVWA en `localhost`

> ⚖️ Todo contra aplicaciones vulnerables **en tu propia máquina** o salas autorizadas (PortSwigger Web Security Academy, TryHackMe). Nunca contra un sitio ajeno.

---

## 🎯 Objetivo

Interceptar, editar y reenviar peticiones con Burp Suite.

## Paso 0: Levanta el blanco

```bash
docker run --rm -d -p 3000:3000 bkimminich/juice-shop:v17.1.1
```

## Paso 1: Configura el proxy

1. Abre Burp Suite (Community) → **Proxy** → **Intercept is on**.
2. En Firefox, pon el proxy HTTP en `127.0.0.1:8080` (o usa FoxyProxy).
3. Visita `http://burp` e instala el certificado CA en Firefox (para ver HTTPS).

**Responde:**
- ¿Por qué necesitas instalar el certificado de Burp?

## Paso 2: Intercepta una petición

Con Intercept activo, navega por Juice Shop y busca un producto.

**Responde:**
- Copia la línea de la petición (`GET /...`). ¿Qué parámetros lleva?

## Paso 3: Repeater

Haz clic derecho en la petición → **Send to Repeater** (Ctrl+R). En Repeater, cambia un parámetro y pulsa **Send**.

**Responde:**
- ¿Cómo cambió la respuesta al modificar el parámetro?

## Paso 4: HTTP History y Scope

Desactiva Intercept. Mira **Proxy → HTTP history**. Define el **Scope** (Target → Scope) con `localhost`.

**Responde:**
- ¿Cuántas peticiones registró al cargar una página? ¿Para qué sirve limitar el scope?

## Paso 5: Decoder

Si ves un valor en Base64 (por ejemplo un token), mándalo a **Decoder** y decodifícalo.

**Responde:**
- ¿Qué contenía?

---

## ✅ Al terminar

- [ ] Burp intercepta tráfico HTTPS del blanco local
- [ ] Usé Repeater para modificar y reenviar
- [ ] Entiendo el HTTP history y el scope

[← Teoría](../1-teoria/04-fallos-autenticacion.md) · [Siguiente: Inyección SQL →](02-inyeccion-sql.md)