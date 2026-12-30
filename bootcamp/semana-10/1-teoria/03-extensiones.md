# 🧩 Extensiones esenciales de Burp

<img src="../0-assets/03-extensiones.svg" alt="Extensiones de Burp" width="100%">

---

## 🎯 Objetivos de aprendizaje

- Instalar extensiones desde el BApp Store
- Conocer las extensiones más útiles en pentesting web
- Automatizar comprobaciones de control de acceso y parámetros
- Manipular tokens JWT

---

## 📚 El BApp Store

**Extender → BApp Store** es el catálogo de extensiones. Muchas requieren configurar **Jython** (Python) o **Java**. Se instalan con un clic y aparecen como pestañas o en el menú contextual.

> 💡 Algunas extensiones potentes solo funcionan con Burp **Pro** (las que usan el escáner). Abajo se indica cuáles van en Community.

---

## 🛠️ Las imprescindibles

| Extensión | Qué hace | Community |
| --- | --- | --- |
| **Autorize** | Reenvía cada petición con la sesión de otro usuario y marca accesos indebidos (IDOR/control de acceso a escala) | ✅ |
| **Param Miner** | Descubre parámetros y cabeceras **ocultos** por fuerza bruta | ✅ |
| **JWT Editor** | Lee, edita y firma tokens JWT; prueba ataques de algoritmo | ✅ |
| **Logger++** | Registro avanzado y buscable de todas las peticiones | ✅ |
| **Turbo Intruder** | Fuzzing ultrarrápido scriptable en Python | ✅ |
| **Hackvertor** | Codificación/transformación de cadenas en línea | ✅ |
| **Active Scan++** | Mejora el escáner activo | ❌ (Pro) |
| **Collaborator Everywhere** | Inyecta payloads OOB en todo el tráfico | ❌ (Pro) |

---

## 🔑 Autorize: control de acceso a escala

El problema de probar IDOR a mano (semana 09) es que es tedioso. **Autorize** automatiza:

1. Le das la cookie de un usuario de **bajo** privilegio.
2. Navegas como usuario **alto**.
3. Autorize repite cada petición con la cookie baja y compara: si la respuesta es igual, hay **acceso indebido**.

Resultado por petición: *Bypassed!*, *Enforced!* o *Is enforced??? (please configure)*. Un *Bypassed!* es un fallo de control de acceso.

---

## 🔍 Param Miner: lo que no se ve

Muchos parámetros no aparecen en los formularios pero el servidor los acepta (`debug=true`, `admin=1`, cabeceras como `X-Forwarded-For`). **Param Miner** los descubre por fuerza bruta con diccionarios, y es clave para encontrar **web cache poisoning** y parámetros ocultos.

---

## 🎫 JWT Editor: atacar tokens

Los **JWT** (JSON Web Tokens) autentican muchas APIs. **JWT Editor** permite probar:

- **`alg: none`**: ¿acepta el servidor un token sin firma?
- **Confusión de algoritmo** (RS256 → HS256): firmar con la clave pública como secreta.
- **Clave débil**: fuerza bruta del secreto de firma (con `hashcat`, semana 15).
- Manipular *claims*: cambiar `"role":"user"` por `"role":"admin"`.

> 🔗 Las APIs y sus JWT son el tema de la semana 11.

---

## ✅ Comprueba que entendiste

1. ¿Qué extensión automatiza la detección de IDOR y cómo?
2. ¿Qué encuentra Param Miner que no ves navegando?
3. Nombra dos ataques a un JWT que pruebas con JWT Editor.

[← Collaborator y OOB](02-collaborator-oob.md) · [Siguiente: Automatización →](04-automatizacion-macros.md)