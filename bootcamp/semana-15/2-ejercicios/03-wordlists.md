# 🏋️ Ejercicio 03: Wordlists dirigidas y reglas

**Tiempo:** 50 min · **Blanco:** un sitio web de laboratorio o público propio

---

## 🎯 Objetivo

Generar wordlists a medida y mutarlas con reglas.

## Paso 1: cewl (palabras del sitio)

```bash
cewl -d 2 -m 5 https://tu-sitio-de-practica -w palabras.txt
wc -l palabras.txt
head palabras.txt
```

**Responde:**
- ¿Qué palabras del sitio captó? ¿Alguna serviría de base para una contraseña?

## Paso 2: crunch (patrones)

```bash
crunch 8 8 -t Empresa%% -o patron.txt     # Empresa + 2 dígitos
wc -l patron.txt
```

**Responde:**
- ¿Cuántas combinaciones generó? ¿Por qué crunch crece tan rápido?

## Paso 3: Reglas de hashcat

```bash
# Mutar tu wordlist y ver el resultado sin crackear
hashcat --stdout palabras.txt -r /usr/share/hashcat/rules/best64.rule | head -30
```

**Responde:**
- ¿En qué convirtió una palabra como `verano`? Da tres mutaciones.

## Paso 4: Combina

Crea una wordlist final: palabras del sitio + año + mutaciones.

**Responde:**
- ¿Por qué esta lista es más efectiva que rockyou contra **esta** organización?

## Paso 5: Reflexión

**Responde:**
- Como defensor, ¿qué política de contraseñas derrota a cewl + reglas? (pista: longitud y aleatoriedad, gestores de contraseñas)

---

## ✅ Al terminar

- [ ] Generé una wordlist con cewl
- [ ] Usé crunch para un patrón
- [ ] Muté palabras con reglas de hashcat

[← Ataques online](02-ataques-online.md) · [Siguiente: Robo y reutilización →](04-robo-reutilizacion.md)