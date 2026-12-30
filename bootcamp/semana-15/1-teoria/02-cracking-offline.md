# 🔨 Cracking offline: John y hashcat

<img src="../0-assets/02-cracking.svg" alt="Cracking de hashes" width="100%">

---

## 🎯 Objetivos de aprendizaje

- Identificar un hash por su formato
- Crackear con John the Ripper y hashcat
- Usar los modos: wordlist, reglas, máscara y fuerza bruta
- Elegir la estrategia según el hash

---

## 📚 Cracking offline

**Offline** significa que tienes el **hash** (lo volcaste de un sistema) y lo atacas en **tu** máquina, sin tocar el objetivo. Pruebas candidatos: hasheas cada uno y comparas. Sin límite de intentos, tan rápido como tu hardware permita.

---

## 🔍 Identificar el hash

Antes de crackear, sabe qué es:

```bash
hashid '$6$xyz$...'
hash-identifier
# o por el prefijo (teoría 01)
```

Esto te da el **modo** correcto de hashcat (`-m`) o el formato de John (`--format`).

---

## 🦖 John the Ripper

```bash
# Automático (detecta formato)
john --wordlist=/usr/share/wordlists/rockyou.txt hashes.txt

# Combinar passwd y shadow de Linux
unshadow /etc/passwd /etc/shadow > combinado.txt
john combinado.txt

# Ver resultados
john --show hashes.txt
```

John es cómodo y detecta formatos solo. Bueno para empezar.

---

## ⚡ hashcat

**hashcat** usa la **GPU**: mucho más rápido para hashes grandes.

```bash
# Wordlist (modo 0), NTLM (-m 1000)
hashcat -m 1000 -a 0 hashes.txt /usr/share/wordlists/rockyou.txt

# SHA-512 de Linux (-m 1800)
hashcat -m 1800 -a 0 shadow.txt rockyou.txt

# Ver crackeados
hashcat -m 1000 hashes.txt --show
```

Modos (`-m`) comunes: `0` MD5, `100` SHA-1, `1000` NTLM, `1800` SHA-512 crypt, `3200` bcrypt, `16500` JWT.

---

## 🎛️ Los cuatro ataques

| `-a` | Ataque | Cuándo |
| --- | --- | --- |
| **0** | Wordlist | Siempre primero: contraseñas conocidas |
| **0 + reglas** | Wordlist mutada | `password` → `P@ssw0rd!` |
| **3** | Máscara (brute dirigido) | Patrón conocido (`?u?l?l?l?d?d`) |
| **1** | Combinación | Unir dos wordlists |

### Reglas

Las **reglas** mutan cada palabra (mayúsculas, números, símbolos):

```bash
hashcat -m 1000 -a 0 hashes.txt rockyou.txt -r /usr/share/hashcat/rules/best64.rule
```

`best64` y `OneRuleToRuleThemAll` son las más usadas: convierten `verano` en `Verano2026!`, `V3r4n0`, etc.

### Máscaras

Para patrones conocidos (p. ej. 8 caracteres, mayúscula + letras + 2 dígitos):

```bash
hashcat -m 1000 -a 3 hashes.txt '?u?l?l?l?l?l?d?d'
```

| Símbolo | Conjunto |
| --- | --- |
| `?l` | a-z |
| `?u` | A-Z |
| `?d` | 0-9 |
| `?s` | símbolos |
| `?a` | todos |

---

## 🧭 Estrategia

```
1. Wordlist sola (rockyou)      → rápido, pilla lo fácil
2. Wordlist + reglas (best64)   → las mutaciones comunes
3. Máscara si conoces el patrón → dirigido
4. Fuerza bruta pura            → último recurso (caro)
```

> 💡 bcrypt/Argon2 son tan lentos que la fuerza bruta es inviable: solo caen por wordlist si la contraseña es débil. Ese es el punto de usarlos.

---

## ✅ Comprueba que entendiste

1. ¿Por qué el cracking offline no tiene límite de intentos?
2. ¿Qué hacen las reglas y por qué multiplican una wordlist?
3. ¿Por qué bcrypt frustra la fuerza bruta?

[← Hashes](01-hashes-credenciales.md) · [Siguiente: Ataques online →](03-ataques-online.md)