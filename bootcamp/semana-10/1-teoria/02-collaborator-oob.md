# 📡 Burp Collaborator y vulnerabilidades fuera de banda

<img src="../0-assets/02-collaborator.svg" alt="Burp Collaborator" width="100%">

---

## 🎯 Objetivos de aprendizaje

- Entender qué es una vulnerabilidad *out-of-band* (OOB)
- Usar Burp Collaborator para detectar interacciones ciegas
- Reconocer SSRF ciego, blind XSS y blind SQLi
- Conocer alternativas al Collaborator

---

## 📚 El problema de lo «ciego»

A veces una vulnerabilidad **existe** pero la respuesta no lo muestra:

- Un **SSRF ciego**: el servidor hace la petición, pero no te devuelve el resultado.
- Un **XSS almacenado** que se ejecuta en el navegador de un administrador que tú no ves.
- Una **inyección SQL ciega** sin diferencia visible en la respuesta.

¿Cómo confirmas que pasó algo si no lo ves en la respuesta? Con un canal **fuera de banda** (*out-of-band*): haces que el servidor vulnerable **te contacte** a un servidor tuyo.

---

## 🛰️ Qué es Burp Collaborator

**Collaborator** es un servidor externo (de PortSwigger) que registra cualquier interacción DNS, HTTP o SMTP que reciba. Burp te da un **subdominio único**:

```
abc123xyz.oastify.com
```

Si inyectas ese dominio en un parámetro vulnerable y el **servidor objetivo** le hace una petición DNS o HTTP, Collaborator lo registra y Burp te avisa. Prueba de que el objetivo procesó tu payload.

```
Payload:  url=http://abc123xyz.oastify.com
          │
          ▼ el servidor objetivo resuelve/visita ese dominio
Collaborator registra: DNS lookup desde la IP del objetivo
          │
          ▼
Burp: "1 interaction received"  → SSRF confirmado
```

---

## 🎯 Vulnerabilidades OOB típicas

| Vulnerabilidad | Cómo se detecta con Collaborator |
| --- | --- |
| **SSRF ciego** | El objetivo hace una petición HTTP/DNS a tu dominio |
| **Blind XSS** | El script de la víctima (p. ej. un admin) carga un recurso tuyo |
| **Blind SQLi** | La BD hace una consulta DNS (`xp_dirtree`, `UTL_HTTP`) a tu dominio |
| **XXE ciego** | El parser XML resuelve una entidad externa hacia tu dominio |
| **Inyección de comandos ciega** | `nslookup tu-dominio` dentro del comando inyectado |

---

## 🧪 Flujo con Collaborator

1. **Copy to clipboard** un payload de Collaborator (Burp → Collaborator tab).
2. Inyéctalo en el parámetro sospechoso.
3. Observa la pestaña Collaborator: ¿llegó una interacción DNS o HTTP?
4. El tipo de interacción y la IP de origen confirman la vulnerabilidad.

> ⚠️ Collaborator completo requiere Burp **Pro**. En la edición Community no está. Para los laboratorios de PortSwigger Academy usa su **exploit server** y su Collaborator de prácticas; fuera de ahí, alternativas abajo.

---

## 🔁 Alternativas gratuitas

| Herramienta | Qué ofrece |
| --- | --- |
| **interactsh** (ProjectDiscovery) | Collaborator libre y autoalojable; cliente `interactsh-client` |
| **webhook.site** | URL única que registra peticiones HTTP |
| **Canarytokens** | Tokens que avisan al ser accedidos |
| Tu propio servidor | `nc -lvnp 80` o un DNS tuyo para ver las peticiones |

---

## ✅ Comprueba que entendiste

1. ¿Qué es una vulnerabilidad *out-of-band* y por qué no se ve en la respuesta?
2. ¿Cómo confirma Collaborator un SSRF ciego?
3. Nombra una alternativa gratuita a Collaborator.

[← Intruder a fondo](01-burp-avanzado-intruder.md) · [Siguiente: Extensiones →](03-extensiones.md)