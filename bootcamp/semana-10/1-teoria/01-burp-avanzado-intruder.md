# 🎛️ Burp Suite avanzado: Repeater e Intruder a fondo

<img src="../0-assets/01-intruder-tipos.svg" alt="Tipos de ataque de Intruder" width="100%">

---

## 🎯 Objetivos de aprendizaje

- Dominar el flujo de Target, Scope y Site map
- Usar los cuatro tipos de ataque de Intruder
- Procesar y codificar payloads
- Extraer datos de las respuestas con grep-match

---

## 📚 Repaso: del proxy al arsenal

En la semana 08 usaste Burp como proxy y conociste Repeater e Intruder. Esta semana exprimes esas herramientas y añades extensiones, ataques fuera de banda y automatización.

Antes de atacar, ordena el objetivo:

- **Target → Site map**: el árbol de todo lo que Burp ha visto. Clic derecho → *Add to scope*.
- **Scope**: limita el trabajo a lo autorizado. Activa *«and URL is in scope»* en los filtros para no ahogarte en ruido.
- **Target → Issue definitions**: referencia de vulnerabilidades (útil con el escáner de la edición Pro).

---

## 🎯 Los cuatro tipos de ataque de Intruder

Intruder inserta **payloads** en **posiciones** que tú marcas (`§...§`). El tipo de ataque define cómo se combinan:

| Tipo | Posiciones | Listas | Uso |
| --- | --- | --- | --- |
| **Sniper** | varias, **una a la vez** | 1 | Fuzzing de un parámetro; probar cada posición por separado |
| **Battering ram** | varias, **el mismo valor** | 1 | El mismo payload en todas las posiciones a la vez |
| **Pitchfork** | varias, **en paralelo** | N (una por posición) | Combinar usuario+contraseña emparejados |
| **Cluster bomb** | varias, **todas las combinaciones** | N | Fuerza bruta usuario × contraseña (producto cartesiano) |

```
Pitchfork:  (user1,pass1), (user2,pass2)         ← parejas
Cluster bomb: (user1,pass1),(user1,pass2),(user2,pass1),(user2,pass2)  ← todas
```

> 💡 Para fuerza bruta de login con lista de usuarios **y** de contraseñas: **cluster bomb**. Para pares credenciales filtradas: **pitchfork**.

---

## ⚙️ Procesamiento de payloads

En **Payloads → Payload processing** transformas cada payload antes de enviarlo:

- Añadir prefijo/sufijo.
- Codificar (URL, Base64) o aplicar hash.
- *Match/replace* con expresiones regulares.

Y en **Payload encoding**, codificar caracteres para saltar filtros.

Ejemplo: generar hashes MD5 al vuelo para atacar un parámetro que espera un hash.

---

## 🔍 Extraer datos: grep-match y grep-extract

- **Grep - Match**: marca las respuestas que contienen (o no) un texto. Así distingues el acierto en una fuerza bruta aunque el código y el tamaño no cambien.
- **Grep - Extract**: saca un valor de cada respuesta (un token, un nombre) a una columna de resultados. Ideal para enumerar: recorre `id=1..1000` y extrae el nombre de usuario de cada respuesta.

---

## 🐢 El límite de la edición Community

El Intruder de la edición **Community** está **estrangulado** (lento, con retardos). Para ataques serios:

- **Turbo Intruder** (extensión): miles de peticiones por segundo, escrito en Python.
- **ffuf** desde la terminal (semana 06) para fuzzing masivo.

> 💡 Flujo real: descubres el ataque en Burp con pocas peticiones; lo ejecutas a escala con Turbo Intruder o ffuf.

---

## ✅ Comprueba que entendiste

1. ¿Qué tipo de ataque usas para usuario × contraseña con dos listas?
2. ¿Para qué sirve grep-extract en una enumeración por IDOR?
3. ¿Por qué el Intruder Community no sirve para fuerza bruta grande y qué usas en su lugar?

[← Volver a la semana](../README.md) · [Siguiente: Collaborator y OOB →](02-collaborator-oob.md)