# 🎫 Autenticación en APIs y JWT

<img src="../0-assets/03-jwt.svg" alt="JWT" width="100%">

---

## 🎯 Objetivos de aprendizaje

- Conocer los esquemas de autenticación de APIs
- Entender la estructura de un JWT
- Explotar los ataques clásicos a JWT
- Reconocer fallos de API keys y OAuth

> 📍 **API2:2023 - Broken Authentication**.

---

## 📚 Cómo se autentican las APIs

| Esquema | Cómo | Riesgo típico |
| --- | --- | --- |
| **API key** | Cabecera `X-API-Key` o parámetro | Clave en el frontend, sin caducidad |
| **Bearer / JWT** | `Authorization: Bearer <token>` | Token manipulable o mal verificado |
| **OAuth 2.0** | Flujo de tokens delegados | *redirect_uri* abierto, *scope* excesivo |
| **Basic** | Usuario:contraseña en Base64 | Credenciales casi en claro |

---

## 🧬 Anatomía de un JWT

Un **JWT** tiene tres partes en Base64url separadas por puntos:

```
eyJhbGciOiJIUzI1NiJ9 . eyJzdWIiOiIxMiIsInJvbGUiOiJ1c2VyIn0 . Rk9f...
└── header ──────────┘ └── payload (claims) ───────────────┘ └ firma ┘
```

- **Header**: algoritmo (`"alg":"HS256"`).
- **Payload**: los *claims* (`"role":"user"`, `"exp":...`). **No está cifrado**, solo codificado: cualquiera lo lee.
- **Firma**: garantiza que no se modificó, **si el servidor la verifica bien**.

```bash
echo 'eyJzdWIiOiIxMiIsInJvbGUiOiJ1c2VyIn0' | base64 -d
```

---

## 💥 Ataques clásicos a JWT

| Ataque | Qué prueba |
| --- | --- |
| **`alg: none`** | ¿Acepta el servidor un token **sin firma**? Cambia el header a `none` y borra la firma |
| **Confusión de algoritmo** | De RS256 (asimétrico) a HS256: firmar con la **clave pública** como secreto HMAC |
| **Secreto débil** | Fuerza bruta del secreto de firma con `hashcat` (semana 15) y rockyou |
| **Claims manipulados** | Cambiar `"role":"user"` a `"admin"` si la firma no se valida |
| **`kid` injection** | Manipular el campo `kid` para apuntar a una clave controlada |

Herramientas: **JWT Editor** (semana 10), **jwt_tool**, `hashcat` para el secreto.

```bash
# Fuerza bruta del secreto de un JWT HS256
hashcat -m 16500 token.jwt /usr/share/wordlists/rockyou.txt
```

---

## 🔑 API keys y OAuth

- **API keys**: busca claves incrustadas en el JavaScript del frontend o en apps móviles (semana 05). Suelen no caducar y dar acceso amplio.
- **OAuth**: revisa el `redirect_uri` (si acepta cualquiera, robas el código de autorización) y el `scope` concedido. Un flujo mal implementado permite secuestrar la cuenta.

---

## 🛡️ Defensas

- **Verificar la firma y el algoritmo esperado** (no confiar en el `alg` del token).
- Secretos **largos y aleatorios**; claves rotadas.
- Tokens con **caducidad corta** y posibilidad de revocación.
- API keys fuera del cliente; con *scope* mínimo y caducidad.

---

## ✅ Comprueba que entendiste

1. ¿Por qué el payload de un JWT no es secreto?
2. ¿En qué consiste el ataque de confusión de algoritmo?
3. ¿Qué revisarías en un flujo OAuth para evitar el secuestro de cuenta?

[← OWASP API Top 10](02-owasp-api-top10.md) · [Siguiente: GraphQL y herramientas →](04-graphql-herramientas.md)