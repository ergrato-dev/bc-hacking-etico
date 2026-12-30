# 📖 Glosario - Pruebas a APIs

## Términos de seguridad de APIs

---

## A

### API

Interfaz por la que las aplicaciones se comunican; en pentesting, el motor tras la interfaz.

### API key

Clave que identifica al cliente ante una API; suele ir en una cabecera.

### alg none

Ataque a JWT que pone el algoritmo en none para enviar un token sin firma.

---

## B

### Batching

Enviar varias operaciones GraphQL en una petición; puede saltar límites de intentos.

### BFLA

Broken Function Level Authorization: acceder a funciones de un rol superior; API5:2023.

### BOLA

Broken Object Level Authorization: el IDOR de las APIs; acceso a objetos ajenos; API1:2023.

### BOPLA

Broken Object Property Level Authorization: acceder o modificar propiedades indebidas; API3:2023.

---

## C

### Confusión de algoritmo

Ataque a JWT que pasa de RS256 a HS256 usando la clave pública como secreto.

---

## G

### GraphQL

Lenguaje de consulta de APIs con un único endpoint y consultas flexibles.

---

## I

### Introspección

Capacidad de GraphQL de describir su propio esquema; revela toda la API si está activa.

---

## J

### JWT

JSON Web Token: token firmado con header, payload (claims) y firma.

### jwt_tool

Herramienta para analizar y atacar tokens JWT.

---

## K

### kiterunner

Herramienta para descubrir rutas de API.

---

## M

### Mass assignment

Enviar campos extra en el JSON que la API asigna sin filtrar (p. ej. role=admin).

---

## O

### OAuth 2.0

Protocolo de autorización delegada; vulnerable por redirect_uri abierto o scope excesivo.

### OpenAPI/Swagger

Especificación que describe los endpoints de una API; si se expone, da el mapa completo.

---

## R

### REST

Estilo de API basado en recursos y métodos HTTP, con JSON.

### Rate limiting

Límite de peticiones por tiempo; su ausencia habilita fuerza bruta y scraping (API4).

---

## V

### Versionado de API

Mantener versiones (/v1/, /v2/); las antiguas suelen quedar vivas y vulnerables (API9).

---

<p align="center"><em>Glosario de la semana</em></p>
