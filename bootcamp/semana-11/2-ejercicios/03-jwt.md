# 🏋️ Ejercicio 03: Autenticación y ataques a JWT

**Tiempo:** 55 min · **Blanco:** crAPI / VAmPI / PortSwigger Academy

---

## 🎯 Objetivo

Analizar y atacar los tokens JWT de una API.

## Paso 1: Decodifica el token

Tras iniciar sesión, copia el `Authorization: Bearer <token>` y decodifícalo:

```bash
echo '<payload_base64>' | base64 -d 2>/dev/null; echo
# o en https://jwt.io (solo con tokens de laboratorio)
```

**Responde:**
- ¿Qué algoritmo usa? ¿Qué claims lleva (`role`, `sub`, `exp`)?

## Paso 2: alg none

Con **JWT Editor** (Burp) o **jwt_tool**, cambia `alg` a `none` y elimina la firma.

```bash
jwt_tool <token> -X a
```

**Responde:**
- ¿Aceptó el servidor el token sin firma?

## Paso 3: Claims manipulados

Cambia `"role":"user"` a `"admin"` (o `sub` a otro usuario) y reenvía.

**Responde:**
- ¿Cambió tu nivel de acceso? Si no, ¿validó la firma?

## Paso 4: Secreto débil

Si es HS256, intenta recuperar el secreto:

```bash
hashcat -m 16500 token.txt /usr/share/wordlists/rockyou.txt
# o
jwt_tool <token> -C -d /usr/share/wordlists/rockyou.txt
```

**Responde:**
- ¿Encontraste el secreto? Con él, podrías firmar cualquier token: ¿por qué es crítico?

## Paso 5: Defensa

**Responde:**
- ¿Qué tres medidas (verificar firma y algoritmo, secreto fuerte, caducidad) habrían frenado tus ataques?

---

## ✅ Al terminar

- [ ] Decodifiqué un JWT y leí sus claims
- [ ] Probé alg:none y claims manipulados
- [ ] Intenté recuperar el secreto HS256

[← BOLA y BFLA](02-bola-bfla.md) · [Siguiente: GraphQL →](04-graphql.md)