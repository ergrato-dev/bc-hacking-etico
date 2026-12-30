# 🔐 Fallos de autenticación

<img src="../0-assets/04-auth.svg" alt="Fallos de autenticación" width="100%">

---

## 🎯 Objetivos de aprendizaje

- Reconocer fallos comunes de autenticación
- Atacar un login por fuerza bruta de forma controlada
- Detectar fallos en la gestión de sesión
- Conocer las defensas (MFA, bloqueo, sesiones seguras)

> 📍 En **OWASP Top 10:2025**, esto es **A07:2025 - Authentication Failures**.

---

## 📚 ¿Qué falla en la autenticación?

La autenticación demuestra **quién eres**. Falla cuando:

- Permite **contraseñas débiles** o credenciales por defecto (`admin/admin`).
- No limita los **intentos**: habilita fuerza bruta.
- Expone si un usuario **existe** (mensajes distintos para «usuario no existe» vs «contraseña incorrecta»): *user enumeration*.
- Gestiona mal la **sesión**: tokens predecibles, que no expiran, o que viajan en la URL.
- Tiene un **reset de contraseña** inseguro (preguntas débiles, tokens adivinables).

---

## 🔨 Fuerza bruta de login

Si no hay límite de intentos, se prueban muchas contraseñas. Con **Burp Intruder**:

1. Captura la petición de login en el Proxy.
2. **Send to Intruder**, marca el campo `password` como posición.
3. Carga una lista de contraseñas (payload).
4. Lanza y observa la **longitud de la respuesta**: la distinta suele ser el acierto.

Con **hydra** desde la terminal:

```bash
hydra -l admin -P /usr/share/seclists/Passwords/rockyou-top1000.txt \
  objetivo http-post-form "/login:user=^USER^&pass=^PASS^:Invalid"
```

- `-l`: usuario; `-P`: lista de contraseñas
- La parte final: ruta, campos y el texto que indica **fallo**

> ⚠️ La fuerza bruta puede **bloquear cuentas** reales y es muy ruidosa. Solo contra objetivos autorizados.

### Password spraying

En vez de muchas contraseñas contra un usuario, una contraseña común (`Primavera2026!`) contra **muchos** usuarios. Evita bloqueos. (Se profundiza en la semana 15.)

---

## 🍪 Gestión de sesión

Tras el login, el servidor da un **token de sesión** (cookie). Problemas:

- **Predecible**: si `session=1002` y `1003` es otro usuario, cambias el número.
- **Sin `HttpOnly`/`Secure`**: robable por XSS o en texto claro.
- **No expira**: sirve para siempre.
- **En la URL**: queda en logs e historial.

Prueba: copia la cookie de sesión a otra sesión del navegador. Si entras, la sesión no está bien atada al usuario.

---

## 🛡️ Defensas

| Defensa | Qué previene |
| --- | --- |
| **MFA / passkeys** | Fuerza bruta y robo de contraseña |
| **Límite de intentos / CAPTCHA** | Fuerza bruta automatizada |
| **Mensajes de error genéricos** | *User enumeration* |
| **Tokens aleatorios, `HttpOnly`+`Secure`** | Robo y predicción de sesión |
| **Expiración e invalidación al cerrar sesión** | Reutilización de sesión |

> 🔗 Esto conecta con bc-cybersecurity semanas 02 (cuentas, MFA) y 09 (web): aquí lo atacas; allí lo defiendes.

---

## ✅ Comprueba que entendiste

1. ¿Por qué un mensaje de error distinto para «usuario no existe» es un fallo?
2. ¿Qué diferencia hay entre fuerza bruta y password spraying?
3. Nombra dos problemas de un token de sesión y su defensa.

[← XSS](03-xss.md) · [Ejercicios →](../2-ejercicios/01-burp-suite.md)