# 🏋️ Ejercicio 03: Extensiones de Burp

**Tiempo:** 60 min · **Blanco:** Juice Shop / PortSwigger Academy

---

## 🎯 Objetivo

Usar Autorize, Param Miner y JWT Editor.

## Paso 0: Instala

En **Extender → BApp Store**, instala **Autorize**, **Param Miner** y **JWT Editor**. Configura Jython si se pide.

## Paso 1: Autorize (control de acceso)

1. Crea dos usuarios en Juice Shop.
2. En Autorize, pega la cookie/token del usuario **bajo**.
3. Navega como usuario **alto**.

**Responde:**
- ¿Qué peticiones marcó Autorize como **Bypassed!**? ¿Qué significan?

## Paso 2: Param Miner

Sobre una petición, clic derecho → **Guess params** (Param Miner).

**Responde:**
- ¿Descubrió parámetros o cabeceras ocultos? ¿Cuáles?

## Paso 3: JWT Editor

Si la app usa JWT (mira la cookie/cabecera `Authorization: Bearer`), ábrelo en **JWT Editor**.

```
Prueba: cambia "alg" a "none" y quita la firma
Prueba: cambia un claim como "role":"user" a "role":"admin"
```

**Responde:**
- ¿Aceptó el servidor un token con `alg: none` o un claim modificado?
- ¿Qué defensa lo impediría? (verificar firma y algoritmo esperado)

## Paso 4: Logger++

Activa **Logger++** y navega.

**Responde:**
- ¿Cómo te ayuda a buscar una petición concreta entre cientos?

---

## ✅ Al terminar

- [ ] Detecté control de acceso roto con Autorize
- [ ] Descubrí parámetros ocultos con Param Miner
- [ ] Manipulé un JWT con JWT Editor

[← Collaborator](02-collaborator.md) · [Siguiente: Automatización →](04-automatizacion.md)