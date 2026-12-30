# 🔄 SSRF y fallos de lógica de negocio

<img src="../0-assets/04-ssrf.svg" alt="SSRF" width="100%">

---

## 🎯 Objetivos de aprendizaje

- Entender y explotar SSRF
- Reconocer fallos de lógica de negocio
- Relacionarlos con el diseño inseguro
- Conocer las defensas

> 📍 Los fallos de diseño son **A06:2025 - Insecure Design**; SSRF se evalúa dentro del control de acceso y la configuración.

---

## 📚 SSRF: Server-Side Request Forgery

La aplicación hace una **petición en tu nombre** a una URL que tú controlas:

```
POST /importar  url=https://ejemplo.com/datos.json
```

Si no valida la URL, le pides al **servidor** que acceda a sitios internos a los que tú no llegas:

```
url=http://localhost/admin
url=http://169.254.169.254/latest/meta-data/      ← metadatos de la nube (AWS)
url=http://192.168.0.5:6379/                      ← Redis interno
```

El servidor, desde **dentro** de la red, alcanza servicios internos y te devuelve la respuesta. En la nube, el endpoint de metadatos (`169.254.169.254`) puede entregar **credenciales temporales**: un SSRF se convierte en compromiso de la cuenta cloud.

---

## 🧠 Fallos de lógica de negocio

No son bugs técnicos, sino **errores en las reglas** de la aplicación. Ejemplos:

- **Precio negativo**: comprar `-5` unidades y que te **abonen** dinero.
- **Saltar pasos**: ir directo a `/checkout/confirmar` sin pagar.
- **Carrera (race condition)**: usar un cupón dos veces enviando peticiones a la vez.
- **Manipular el flujo**: cambiar `paso=3` por `paso=5` para saltar la verificación.

Se encuentran **entendiendo** la aplicación, no con herramientas automáticas. Por eso los escáneres no los ven y son tan valiosos en un pentest.

---

## 🏗️ Diseño inseguro (A06:2025)

Muchos de estos fallos nacen en el **diseño**, no en el código: faltó pensar el abuso. La defensa empieza antes de programar, con **modelado de amenazas** (lo viste en bc-cybersecurity semana 01):

- ¿Qué pasa si el usuario envía valores imposibles?
- ¿Qué pasa si salta un paso o repite una acción?
- ¿Qué recursos internos no deberían ser alcanzables?

---

## 🛡️ Defensas

| Vulnerabilidad | Defensa |
| --- | --- |
| **SSRF** | Lista blanca de destinos; bloquear IP internas y metadatos; no seguir redirecciones |
| **Lógica de negocio** | Validar reglas en el servidor; límites (cantidades, precios); controlar el flujo y la concurrencia |
| **Diseño inseguro** | Modelado de amenazas; patrones seguros desde el diseño |

---

## 🔗 Cierre del bloque web

Con las semanas 08 y 09 cubriste el grueso del **OWASP Top 10:2025** desde el ataque:

```
A01 Broken Access Control    ← IDOR, escalada (sem 09)
A02 Security Misconfiguration ← credenciales, cabeceras (sem 09)
A05 Injection                ← SQLi, XSS (sem 08)
A06 Insecure Design          ← lógica de negocio (sem 09)
A07 Authentication Failures   ← login, sesión (sem 08)
```

Las semanas 10-11 profundizan en Burp avanzado y APIs.

---

## ✅ Comprueba que entendiste

1. ¿Por qué un SSRF en la nube puede entregar credenciales?
2. Da un ejemplo de fallo de lógica de negocio que un escáner no detectaría.
3. ¿Dónde empieza la defensa del diseño inseguro?

[← Path traversal](03-path-traversal-archivos.md) · [Ejercicios →](../2-ejercicios/01-idor.md)