# 🕸️ GraphQL y herramientas de API

<img src="../0-assets/04-graphql.svg" alt="GraphQL" width="100%">

---

## 🎯 Objetivos de aprendizaje

- Entender GraphQL y su superficie de ataque
- Usar la introspección para mapear el esquema
- Conocer las herramientas de pruebas de API
- Reconocer el abuso de consumo de recursos

---

## 📚 GraphQL: un solo endpoint, muchas consultas

A diferencia de REST, **GraphQL** expone **un único endpoint** (`/graphql`) y el cliente pide exactamente los campos que quiere con un lenguaje de consulta:

```graphql
query {
  user(id: 42) {
    name
    email
  }
}
```

Esto cambia la superficie: no hay muchas rutas, pero sí mucho poder en la consulta.

---

## 🔎 Introspección: el esquema regalado

GraphQL puede **describirse a sí mismo**. Si la **introspección** está activa (común en desarrollo), obtienes el esquema completo: tipos, consultas, mutaciones:

```graphql
query { __schema { types { name fields { name } } } }
```

Con eso tienes el mapa entero de la API. Herramientas como **GraphQL Voyager** o **InQL** (extensión de Burp) lo visualizan.

> 💡 Si la introspección está desactivada, prueba igual: muchos servidores filtran campos por mensajes de error (*field suggestions*).

---

## 💥 Ataques en GraphQL

| Ataque | Qué es |
| --- | --- |
| **BOLA/BFLA** | Igual que en REST: `user(id: 1002)` ajeno, mutaciones de admin |
| **Mass assignment** | Campos extra en una mutación |
| **Consultas anidadas** (DoS) | Consultas profundas que agotan recursos (API4) |
| **Batching** | Enviar muchas operaciones en una petición para saltar límites de intentos |

El **batching** es peligroso para la autenticación: mandas 1000 intentos de login en **una** petición, saltándote el límite por petición.

---

## 📉 Consumo no restringido (API4)

Las APIs que no limitan **cuánto** pides permiten abuso:

- Pedir `?limit=1000000` y tumbar el servidor.
- Consultas GraphQL profundamente anidadas.
- Sin *rate limiting*: fuerza bruta y *scraping* masivo.

Defensa: paginación, límites de profundidad y complejidad, *rate limiting*.

---

## 🧰 Herramientas de pruebas de API

| Herramienta | Uso |
| --- | --- |
| **Postman / Insomnia** | Construir y repetir peticiones a mano |
| **Burp Suite** | Interceptar, Repeater, Intruder sobre la API |
| **InQL** | Extensión de Burp para GraphQL |
| **kiterunner** | Descubrir rutas de API |
| **ffuf** | Fuzzing de endpoints y parámetros |
| **jwt_tool** | Atacar tokens JWT |
| **mitmproxy** | Interceptar tráfico de apps móviles |

> 💡 Flujo típico: Postman/Swagger para entender la API, Burp para interceptar y manipular, ffuf/kiterunner para descubrir lo oculto.

---

## 🔗 Cierre del bloque web (semanas 08-11)

```
08 Web I       → inyección, XSS, autenticación
09 Web II      → acceso, configuración, archivos, SSRF
10 Burp avanzado → extensiones, OOB, automatización
11 APIs        → BOLA, BFLA, JWT, GraphQL
```

A partir de la semana 12 cambias de la web al **análisis de vulnerabilidades y la explotación de sistemas**.

---

## ✅ Comprueba que entendiste

1. ¿Qué te da la introspección de GraphQL?
2. ¿Por qué el *batching* salta los límites de intentos de login?
3. Nombra dos herramientas para probar APIs y para qué sirve cada una.

[← Autenticación y JWT](03-autenticacion-jwt.md) · [Ejercicios →](../2-ejercicios/01-descubrir-api.md)