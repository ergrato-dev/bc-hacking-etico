# 🕸️ Anatomía de una petición web y Burp Suite

<img src="../0-assets/01-burp-proxy.svg" alt="Burp como proxy" width="100%">

---

## 🎯 Objetivos de aprendizaje

- Entender la estructura de una petición y respuesta HTTP
- Identificar dónde entra la entrada del usuario
- Configurar Burp Suite como proxy entre el navegador y la web
- Usar Proxy, Repeater e Intruder

---

## 📚 La petición HTTP, por dentro

Toda interacción web es una petición y una respuesta:

```
GET /perfil?id=42 HTTP/1.1          ← método, ruta, parámetro
Host: app.ejemplo.com
Cookie: session=abc123              ← sesión del usuario
User-Agent: Mozilla/5.0
```

```
HTTP/1.1 200 OK                     ← código de estado
Content-Type: text/html
Set-Cookie: session=abc123
<html>...</html>                    ← cuerpo
```

Los puntos donde el usuario **mete datos** son los que un atacante manipula:

- **Parámetros de URL**: `?id=42`, `?q=hola`
- **Cuerpo POST**: formularios, JSON
- **Cabeceras**: `Cookie`, `User-Agent`, `Referer`, `Host`
- **Rutas**: `/usuario/42`

> 💡 Regla de oro del web hacking: **toda** entrada del usuario es sospechosa. El servidor nunca debe confiar en ella.

---

## 🧰 ¿Qué es Burp Suite?

**Burp Suite** es la navaja suiza del pentesting web. Se sitúa como **proxy** entre tu navegador y la aplicación: ve, detiene y modifica cada petición antes de que llegue al servidor.

```
Navegador ──► Burp (proxy) ──► Servidor web
          ◄──              ◄──
       aquí ves y editas cada petición
```

La edición Community (gratuita) trae todo lo necesario para esta semana.

---

## 🔧 Configurar Burp con Firefox en Kali

1. Abre Burp Suite → pestaña **Proxy** → **Intercept**.
2. Burp escucha en `127.0.0.1:8080` por defecto.
3. En Firefox, configura el proxy HTTP a `127.0.0.1:8080` (o usa la extensión **FoxyProxy**).
4. Instala el certificado de Burp: visita `http://burp` → *CA Certificate* → impórtalo en Firefox para ver HTTPS.

> 💡 Usa un Firefox dedicado a pruebas con FoxyProxy para activar/desactivar el proxy con un clic.

---

## 🛠️ Las herramientas clave de Burp

| Herramienta | Para qué |
| --- | --- |
| **Proxy** | Interceptar y modificar peticiones al vuelo |
| **Repeater** | Reenviar una petición una y otra vez, cambiándola |
| **Intruder** | Automatizar ataques (fuerza bruta, fuzzing de parámetros) |
| **Decoder** | Codificar/decodificar (URL, Base64, hex) |
| **Comparer** | Comparar dos respuestas |

### El flujo típico

1. **Proxy**: capturas una petición interesante (un login, una búsqueda).
2. **Send to Repeater** (Ctrl+R): la editas y reenvías para probar payloads a mano.
3. **Send to Intruder** (Ctrl+I): automatizas cuando hay que probar muchos valores.

---

## 🎯 Scope: no dispares a todo

Define el **scope** (Target → Scope) con los dominios autorizados. Así Burp solo registra y ataca lo que debes tocar, y no, por ejemplo, Google Analytics.

```
Scope: app.ejemplo.com, *.ejemplo.com
```

> ⚖️ El scope técnico refleja el **alcance legal** del contrato. Fuera de él, no tienes autorización.

---

## ✅ Comprueba que entendiste

1. Nombra cuatro lugares donde el usuario puede inyectar datos en una petición.
2. ¿Qué papel cumple Burp entre el navegador y el servidor?
3. ¿Cuándo usas Repeater y cuándo Intruder?

[← Volver a la semana](../README.md) · [Siguiente: Inyección SQL →](02-inyeccion-sql.md)