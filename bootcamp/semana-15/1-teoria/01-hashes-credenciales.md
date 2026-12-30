# 🔑 Hashes y dónde viven las credenciales

<img src="../0-assets/01-hashes.svg" alt="Hashes de contraseñas" width="100%">

---

## 🎯 Objetivos de aprendizaje

- Diferenciar hash de cifrado
- Reconocer los tipos de hash comunes
- Saber dónde se guardan las credenciales en Linux y Windows
- Entender el salt y por qué importa

---

## 📚 Hash vs cifrado

- **Cifrado**: reversible con una clave. Lo viste en bc-cybersecurity (semanas 05-06).
- **Hash**: **irreversible**. Una función que convierte la contraseña en una cadena fija. No se «descifra»: se **compara**.

Para autenticar, el sistema guarda el **hash** de tu contraseña, no la contraseña. Al iniciar sesión, hashea lo que escribes y compara. Por eso un atacante que roba la base no tiene las contraseñas... **directamente**: debe **crackear** los hashes.

---

## 🧬 Tipos de hash

| Hash | Dónde | Fuerza |
| --- | --- | --- |
| **MD5** | Antiguo, aún se ve | Roto; rapidísimo de crackear |
| **SHA-1 / SHA-256** | Común | Rápido; débil para contraseñas sin salt |
| **NTLM** | Windows (SAM/NTDS) | Rápido; sin salt, muy crackeable |
| **bcrypt / scrypt / Argon2** | Apps modernas | **Lento a propósito**: resistente a fuerza bruta |

> 💡 La clave no es solo el algoritmo, sino la **velocidad**. MD5/NTLM se prueban a miles de millones por segundo en GPU; bcrypt a unos pocos miles. Por eso las apps buenas usan bcrypt/Argon2 (bc-cybersecurity semana 04).

---

## 🧂 El salt

Un **salt** es un valor aleatorio único por usuario que se añade antes de hashear:

```
hash = H(salt + contraseña)
```

Sin salt, dos usuarios con la misma contraseña tienen el **mismo** hash, y sirven las **rainbow tables** (tablas precomputadas). Con salt, cada hash es único y hay que atacarlos de uno en uno. NTLM **no** tiene salt; bcrypt **sí** (incluido en el propio hash).

---

## 🗄️ ¿Dónde viven las credenciales?

### Linux

```
/etc/passwd    → usuarios (sin contraseñas hoy)
/etc/shadow    → hashes (solo root lee)
```

Formato de `shadow`:

```
root:$6$salt$hash:...     ← $6$ = SHA-512 con salt
```

| Prefijo | Algoritmo |
| --- | --- |
| `$1$` | MD5 |
| `$5$` | SHA-256 |
| `$6$` | SHA-512 |
| `$2y$` | bcrypt |
| `$y$` | yescrypt (moderno) |

### Windows

| Ubicación | Qué guarda |
| --- | --- |
| **SAM** | Hashes locales (NTLM) |
| **NTDS.dit** | Hashes del dominio (Active Directory) |
| **LSASS** (memoria) | Credenciales en uso (texto, hashes, tickets) |

---

## 🎯 El flujo del atacante

```
1. Comprometer un sistema (semanas 13-14)
2. Volcar hashes (shadow, SAM, LSASS)
3. Crackear offline (teoría 02) o reutilizar (teoría 04)
4. Usar las credenciales para moverse y escalar
```

---

## ✅ Comprueba que entendiste

1. ¿Por qué un hash no se «descifra»?
2. ¿Qué aporta el salt y por qué NTLM es tan crackeable?
3. ¿Dónde viven los hashes en Linux y en Windows?

[← Volver a la semana](../README.md) · [Siguiente: Cracking offline →](02-cracking-offline.md)