# 🏋️ Ejercicio 04: GraphQL

**Tiempo:** 55 min · **Blanco:** Damn Vulnerable GraphQL App (DVGA) o Juice Shop

---

## 🎯 Objetivo

Explorar y atacar una API GraphQL.

## Paso 0: Levanta DVGA

```bash
docker run --rm -d -p 5013:5013 -e WEB_HOST=0.0.0.0 dolevf/dvga
```

El endpoint suele ser `http://localhost:5013/graphql`.

## Paso 1: Introspección

```bash
curl -s -X POST http://localhost:5013/graphql \
  -H "Content-Type: application/json" \
  -d '{"query":"{ __schema { types { name } } }"}' | jq
```

**Responde:**
- ¿Está activa la introspección? ¿Qué tipos y operaciones expone?

## Paso 2: Visualiza el esquema

Instala **InQL** (BApp Store) o usa GraphQL Voyager.

**Responde:**
- ¿Qué consultas y mutaciones ofrece? ¿Alguna parece administrativa?

## Paso 3: Consulta datos

```graphql
query { users { id username password } }
```

**Responde:**
- ¿Obtuviste campos sensibles?

## Paso 4: Batching (saltar límite de intentos)

Envía varias operaciones de login en una sola petición (array de queries o alias).

**Responde:**
- ¿Pudiste probar muchas contraseñas en una petición? ¿Por qué eso evade el *rate limiting* por petición?

## Paso 5: Defensa

**Responde:**
- ¿Por qué se desactiva la introspección en producción?
- ¿Qué límites frenan el batching y las consultas anidadas?

---

## ✅ Al terminar

- [ ] Usé la introspección para mapear el esquema
- [ ] Consulté datos sensibles
- [ ] Entendí el abuso por batching y sus defensas

[← Auth y JWT](03-jwt.md) · [Proyecto →](../3-proyecto/proyecto-pentest-api.md)