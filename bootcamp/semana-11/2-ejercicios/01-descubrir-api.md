# 🏋️ Ejercicio 01: Descubrir y mapear una API

**Tiempo:** 55 min · **Blanco:** OWASP crAPI o VAmPI (local, Docker)

> ⚖️ APIs deliberadamente vulnerables **en tu máquina** o laboratorios autorizados.

---

## 🎯 Objetivo

Levantar una API vulnerable, descubrir sus endpoints y leer su especificación.

## Paso 0: Levanta crAPI o VAmPI

```bash
# VAmPI (ligera, con y sin vulnerabilidades)
docker run --rm -d -p 5000:5000 erev0s/vampi:latest
# crAPI (completa; clona y usa su docker compose)
# https://github.com/OWASP/crAPI
```

## Paso 1: Especificación OpenAPI/Swagger

```bash
curl -s http://localhost:5000/openapi.json | jq '.paths | keys'
curl -s http://localhost:5000/ui/              # Swagger UI
```

**Responde:**
- ¿Cuántos endpoints lista? ¿Qué métodos aceptan?

## Paso 2: Interactúa con un endpoint

```bash
curl -s http://localhost:5000/users/v1 | jq
```

**Responde:**
- ¿Qué datos devuelve? ¿Alguno sensible (hashes, correos)?

## Paso 3: Fuzzing de endpoints

```bash
ffuf -u http://localhost:5000/FUZZ -w /usr/share/seclists/Discovery/Web-Content/api/api-endpoints.txt -mc 200,401,403
```

**Responde:**
- ¿Descubriste rutas que no estaban en la especificación?

## Paso 4: Versiones

Busca `/v1/` y `/v2/` de los mismos recursos.

**Responde:**
- ¿Hay versiones antiguas vivas? ¿Se comportan distinto?

## Paso 5: Documenta el mapa

Crea `mapa-api.md`: endpoint, método, autenticación requerida, datos que maneja.

---

## ✅ Al terminar

- [ ] Levanté una API vulnerable local
- [ ] Leí su especificación y enumeré endpoints
- [ ] Encontré rutas ocultas y versiones viejas

[← Teoría](../1-teoria/04-graphql-herramientas.md) · [Siguiente: BOLA y BFLA →](02-bola-bfla.md)