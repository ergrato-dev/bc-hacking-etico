# 🏋️ Ejercicio 02: BOLA, BFLA y mass assignment

**Tiempo:** 60 min · **Blanco:** crAPI / VAmPI

---

## 🎯 Objetivo

Explotar los fallos de autorización más comunes en APIs.

## Paso 1: BOLA (API1)

Autentícate y busca una petición con un ID de objeto (un pedido, un perfil, un vehículo en crAPI). Cámbialo por otro.

```
GET /identity/api/v2/vehicle/{id}/location
```

**Responde:**
- ¿Accediste a datos de otro usuario? ¿El servidor comprobó la propiedad?

## Paso 2: Enumerar con Intruder/ffuf

Recorre el ID `1..50` y extrae un dato de cada respuesta.

**Responde:**
- ¿Cuántos objetos ajenos pudiste leer?

## Paso 3: BFLA (API5)

Prueba una función administrativa con tu usuario normal: cambia el método (GET→DELETE) o accede a `/admin/`.

```
DELETE /api/v1/users/42
POST   /api/v1/admin/...
```

**Responde:**
- ¿Ejecutaste una acción de admin? ¿Qué debería haberlo impedido?

## Paso 4: Mass assignment (BOPLA)

En un registro o actualización, añade campos extra al JSON:

```json
{ "username": "ana", "email": "ana@x.com", "role": "admin", "credit": 9999 }
```

**Responde:**
- ¿La API aceptó `role` o `credit`? ¿Te dio privilegios o saldo?

## Paso 5: Defensa

**Responde:**
- ¿Qué comprobación frena BOLA? ¿Qué frena mass assignment (lista blanca de campos)?

---

## ✅ Al terminar

- [ ] Exploté un BOLA y lo enumeré
- [ ] Ejecuté una función de admin por BFLA
- [ ] Escalé privilegios con mass assignment

[← Descubrir API](01-descubrir-api.md) · [Siguiente: Auth y JWT →](03-jwt.md)