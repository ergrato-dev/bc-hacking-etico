# 🔟 OWASP API Security Top 10:2023

<img src="../0-assets/02-bola.svg" alt="BOLA" width="100%">

---

## 🎯 Objetivos de aprendizaje

- Conocer el OWASP API Security Top 10:2023
- Explotar BOLA, BFLA y BOPLA
- Entender por qué las APIs tienen su propio Top 10
- Relacionarlo con el Top 10 web

---

## 📚 ¿Por qué un Top 10 aparte?

Las APIs tienen riesgos propios: exponen **objetos e identificadores** directamente, confían en el cliente para filtrar, y su autenticación es distinta. OWASP mantiene un **API Security Top 10** separado del web.

| # | Riesgo (2023) |
| --- | --- |
| **API1** | Broken Object Level Authorization (**BOLA**) |
| **API2** | Broken Authentication |
| **API3** | Broken Object Property Level Authorization (**BOPLA**) |
| **API4** | Unrestricted Resource Consumption |
| **API5** | Broken Function Level Authorization (**BFLA**) |
| **API6** | Unrestricted Access to Sensitive Business Flows |
| **API7** | Server Side Request Forgery (**SSRF**) |
| **API8** | Security Misconfiguration |
| **API9** | Improper Inventory Management |
| **API10** | Unsafe Consumption of APIs |

Los tres primeros de autorización (API1, API3, API5) son los más explotados.

---

## 🥇 BOLA (API1): el IDOR de las APIs

**BOLA** es el IDOR (semana 09) llevado a las APIs, y el riesgo número uno. La API expone un identificador de objeto y no comprueba que sea tuyo:

```
GET /api/v1/orders/1001    ← tu pedido
GET /api/v1/orders/1002    ← ¿el pedido de OTRO usuario?
```

Como las APIs trabajan con IDs crudos todo el tiempo, BOLA está **por todas partes**. Enumerar con Intruder o ffuf da acceso masivo a datos ajenos.

---

## 🔧 BFLA (API5): funciones que no te tocan

**BFLA** es la escalada **vertical** en APIs: acceder a **funciones** de un rol superior. A menudo basta cambiar el método o la ruta:

```
GET  /api/v1/users/42        ← lo que puedes hacer
DELETE /api/v1/users/42      ← ¿puedes borrar? (función de admin)
POST /api/v1/admin/users     ← endpoint administrativo
```

Prueba métodos distintos y rutas `/admin/` con tu usuario normal.

---

## 📝 BOPLA (API3) y mass assignment

**BOPLA** es acceder o modificar **propiedades** que no deberías. Su forma clásica es el **mass assignment**: envías campos extra en el JSON y la API los acepta sin filtrar:

```json
// Registro normal
{ "usuario": "ana", "email": "ana@x.com" }

// Con mass assignment
{ "usuario": "ana", "email": "ana@x.com", "role": "admin", "saldo": 9999 }
```

Si la API asigna `role` y `saldo` directamente al objeto, te vuelves administrador. También al revés: la API **devuelve** campos sensibles (`password_hash`, `isAdmin`) que no debería.

---

## 🔗 Relación con el Top 10 web

| API Top 10 | Equivalente web |
| --- | --- |
| BOLA (API1) | IDOR / Broken Access Control (A01) |
| BFLA (API5) | Escalada vertical (A01) |
| Broken Auth (API2) | Authentication Failures (A07) |
| Misconfiguration (API8) | Security Misconfiguration (A02) |
| SSRF (API7) | A06 / lógica |

Las bases son las mismas; cambia que en APIs todo es **explícito y automatizable**.

---

## ✅ Comprueba que entendiste

1. ¿Qué es BOLA y por qué es el riesgo número uno en APIs?
2. ¿En qué se diferencia BFLA de BOLA?
3. ¿Qué es mass assignment y cómo lo pruebas?

[← APIs y superficie](01-apis-superficie.md) · [Siguiente: Autenticación y JWT →](03-autenticacion-jwt.md)