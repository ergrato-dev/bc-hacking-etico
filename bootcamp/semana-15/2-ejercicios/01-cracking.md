# 🏋️ Ejercicio 01: Crackear hashes con John y hashcat

**Tiempo:** 60 min · **Blanco:** hashes de tu propio laboratorio

> ⚖️ Crackea solo hashes **tuyos** o de laboratorio. Crackear hashes de terceros sin autorización es ilegal.

---

## 🎯 Objetivo

Identificar y crackear hashes con las dos herramientas estándar.

## Paso 1: Genera hashes de práctica

```bash
# Crea usuarios de prueba en una VM y mira /etc/shadow (con root)
# O genera hashes controlados:
echo -n 'Verano2026!' | md5sum
openssl passwd -6 'Primavera!'      # SHA-512 estilo shadow
```

## Paso 2: Identifica

```bash
hashid '<hash>'
```

**Responde:**
- ¿Qué algoritmo es? ¿Qué modo de hashcat (-m) le corresponde?

## Paso 3: John the Ripper

```bash
echo '<usuario>:<hash>' > hashes.txt
john --wordlist=/usr/share/wordlists/rockyou.txt hashes.txt
john --show hashes.txt
```

**Responde:**
- ¿Crackeó la contraseña? ¿Cuánto tardó?

## Paso 4: hashcat con reglas

```bash
hashcat -m 0 -a 0 hashes_md5.txt /usr/share/wordlists/rockyou.txt -r /usr/share/hashcat/rules/best64.rule
hashcat -m 0 hashes_md5.txt --show
```

**Responde:**
- ¿Las reglas crackearon algo que la wordlist sola no? Da un ejemplo.

## Paso 5: Máscara

Si conoces el patrón (p. ej. mayúscula + 5 letras + 2 dígitos):

```bash
hashcat -m 0 -a 3 hash.txt '?u?l?l?l?l?l?d?d'
```

**Responde:**
- ¿Cuándo es la máscara mejor que la wordlist?

---

## ✅ Al terminar

- [ ] Identifiqué hashes con hashid
- [ ] Cracké con John y con hashcat
- [ ] Usé reglas y una máscara

[← Teoría](../1-teoria/04-robo-reutilizacion.md) · [Siguiente: Ataques online →](02-ataques-online.md)