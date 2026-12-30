# 🔌 APIs: superficie y descubrimiento

<img src="../0-assets/01-api-rest.svg" alt="API REST" width="100%">

---

## 🎯 Objetivos de aprendizaje

- Entender qué es una API REST y su estructura
- Leer una especificación OpenAPI/Swagger
- Descubrir endpoints de una API
- Reconocer por qué las APIs amplían la superficie de ataque

---

## 📚 ¿Qué es una API?

Una **API** (*Application Programming Interface*) es la puerta por la que las aplicaciones se hablan entre sí. La web moderna es una interfaz (navegador o app móvil) que consume una **API** por debajo. Atacar la API es atacar el **motor**, saltándote la capa visual.

Las más comunes son **REST**: operan sobre recursos con métodos HTTP y suelen intercambiar **JSON**.

---

## 🧭 Anatomía de una petición REST

```
POST /api/v1/users/42/orders HTTP/1.1
Host: api.ejemplo.com
Authorization: Bearer eyJhbGciOi...        ← token
Content-Type: application/json

{ "producto": "A123", "cantidad": 2 }      ← cuerpo JSON
```

| Método | Acción típica |
| --- | --- |
| **GET** | Leer un recurso |
| **POST** | Crear |
| **PUT / PATCH** | Modificar |
| **DELETE** | Borrar |

El **recurso** va en la ruta (`/users/42/orders`); los **identificadores** (`42`) son el blanco favorito del BOLA (teoría 02).

---

## 📄 OpenAPI / Swagger: el mapa regalado

Muchas APIs publican su **especificación** OpenAPI (antes Swagger): la lista completa de endpoints, parámetros y métodos. Si la encuentras, tienes el mapa entero:

```
/swagger.json      /swagger-ui/      /openapi.json
/api-docs          /v2/api-docs      /api/swagger
```

```bash
curl -s http://api.objetivo/swagger.json | jq '.paths | keys'
```

> 💡 Una Swagger UI expuesta es oro: lista cada endpoint, su método y sus parámetros, y a veces deja **probarlos** desde el navegador.

---

## 🔍 Descubrir endpoints sin especificación

Si no hay Swagger, descubres la API por otros medios:

- **Tráfico de la app**: usa el proxy de Burp con la **app móvil** o el frontend para ver qué endpoints llama.
- **JavaScript del frontend**: contiene las rutas de la API (`/api/v1/...`).
- **Fuzzing** con diccionarios de API:

```bash
ffuf -u http://api.objetivo/api/v1/FUZZ -w /usr/share/seclists/Discovery/Web-Content/api/api-endpoints.txt
```

- **kiterunner**: herramienta especializada en descubrir rutas de API.

---

## 📈 Versionado: puertas viejas

Las APIs se versionan (`/v1/`, `/v2/`). Una versión **antigua** suele seguir viva y menos protegida:

```
/api/v2/users/42   → control de acceso corregido
/api/v1/users/42   → ¡la versión vieja sin el arreglo!
```

Esto es **gestión inadecuada de inventario** (API9:2023). Prueba siempre las versiones anteriores.

---

## ✅ Comprueba que entendiste

1. ¿Por qué atacar la API es «atacar el motor»?
2. ¿Qué te da una especificación OpenAPI/Swagger expuesta?
3. ¿Por qué pruebas las versiones antiguas de una API?

[← Volver a la semana](../README.md) · [Siguiente: OWASP API Top 10 →](02-owasp-api-top10.md)