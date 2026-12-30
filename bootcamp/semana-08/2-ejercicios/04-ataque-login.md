# 🏋️ Ejercicio 04: Ataque a la autenticación

**Tiempo:** 55 min · **Blanco:** DVWA (Brute Force) o sala autorizada

> ⚖️ La fuerza bruta puede bloquear cuentas. Hazla **solo** contra tu laboratorio o una sala autorizada.

---

## 🎯 Objetivo

Atacar un login por fuerza bruta y evaluar la gestión de sesión.

## Paso 1: Fuerza bruta con Burp Intruder

1. En DVWA → **Brute Force**, intenta un login y captúralo en Burp.
2. **Send to Intruder**, marca `password` como posición (*Sniper*).
3. En **Payloads**, carga `/usr/share/seclists/Passwords/Common-Credentials/10-million-password-list-top-1000.txt`.
4. Lanza el ataque y ordena por **Length**.

**Responde:**
- ¿Qué contraseña tiene una longitud de respuesta distinta? ¿Es la correcta?

## Paso 2: hydra

```bash
hydra -l admin -P /usr/share/seclists/Passwords/Common-Credentials/10-million-password-list-top-1000.txt \
  localhost -s 8080 http-get-form "/vulnerabilities/brute/:username=^USER^&password=^PASS^&Login=Login:Username and/or password incorrect"
```

**Responde:**
- ¿Encontró la contraseña? Compara con Intruder.

## Paso 3: User enumeration

Prueba un usuario que no exista y otro que sí, con contraseña mala.

**Responde:**
- ¿Los mensajes de error son distintos? ¿Por qué eso ayuda al atacante?

## Paso 4: Gestión de sesión

Tras iniciar sesión, mira la cookie en Burp.

**Responde:**
- ¿Tiene `HttpOnly` y `Secure`? ¿El valor parece aleatorio o predecible?
- Copia la cookie a otra ventana privada: ¿entras sin login?

## Paso 5: Defensa

**Responde:**
- Lista tres medidas que frenarían tu ataque del paso 1 (pista: límite de intentos, CAPTCHA, MFA).

---

## ✅ Al terminar

- [ ] Hice fuerza bruta con Intruder y hydra
- [ ] Detecté user enumeration
- [ ] Evalué la seguridad de la cookie de sesión

[← XSS](03-xss.md) · [Proyecto →](../3-proyecto/proyecto-informe-web.md)