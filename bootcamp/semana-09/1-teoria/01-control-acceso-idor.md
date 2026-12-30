# 🚪 Control de acceso roto e IDOR

<img src="../0-assets/01-idor.svg" alt="IDOR" width="100%">

---

## 🎯 Objetivos de aprendizaje

- Entender el control de acceso y cómo se rompe
- Explotar IDOR (referencias directas inseguras)
- Diferenciar escalada horizontal y vertical
- Conocer las defensas correctas

> 📍 En **OWASP Top 10:2025** es **A01:2025 - Broken Access Control**, el riesgo número uno.

---

## 📚 Autenticación vs autorización

Dos cosas distintas que se confunden:

- **Autenticación** (semana 08): demuestra **quién eres** (login).
- **Autorización / control de acceso**: decide **qué puedes hacer** una vez dentro.

El control de acceso roto es cuando, estando autenticado, accedes a lo que **no te corresponde**.

---

## 🔢 IDOR: Insecure Direct Object Reference

La aplicación expone un **identificador** y confía en él sin comprobar que sea tuyo:

```
GET /factura?id=1001      ← tu factura
GET /factura?id=1002      ← ¿la factura de OTRO usuario?
```

Si cambias `1001` por `1002` y ves la factura ajena, hay **IDOR**. El servidor autenticó que estás logueado, pero **no** verificó que la factura 1002 sea tuya.

Variantes:

- IDs secuenciales (`id=1`, `id=2`): triviales de enumerar.
- UUID o hash: más difícil de adivinar, pero sigue siendo IDOR si no hay comprobación.
- En el cuerpo POST, en cookies, en cabeceras.

> 💡 Automatiza con Burp Intruder: recorre `id=1..9999` y filtra por las respuestas con datos.

---

## 📈 Escalada: horizontal y vertical

- **Horizontal**: accedes a datos de **otro usuario del mismo nivel** (tu factura → factura de otro cliente). IDOR es el caso típico.
- **Vertical**: ganas **privilegios superiores** (usuario → administrador). Por ejemplo, accedes a `/admin` sin ser admin, o cambias `role=user` por `role=admin` en una petición.

### Forced browsing

Acceder a rutas protegidas **adivinando** la URL, sin enlace:

```
/admin/panel
/api/v1/users/all
/backup/db.sql
```

Si funcionan sin ser admin, el control de acceso está roto.

---

## 🛡️ Defensas

| Defensa | Qué hace |
| --- | --- |
| **Comprobar propiedad en el servidor** | Verificar que el objeto pertenece al usuario en **cada** petición |
| **Negar por defecto** | Sin permiso explícito, se deniega |
| **Control de acceso centralizado** | Una sola capa que decide, no comprobaciones dispersas |
| **No confiar en el cliente** | Ocultar un botón no protege el endpoint |

> ⚠️ El error clásico: proteger el **menú** pero no el **endpoint**. Si `/admin` no aparece en el menú pero responde al acceder directo, estás expuesto.

---

## ✅ Comprueba que entendiste

1. ¿Qué diferencia hay entre autenticación y autorización?
2. ¿Cómo detectas un IDOR en `GET /factura?id=1001`?
3. ¿Por qué ocultar un botón de admin no es control de acceso?

[← Volver a la semana](../README.md) · [Siguiente: Configuración insegura →](02-configuracion-insegura.md)