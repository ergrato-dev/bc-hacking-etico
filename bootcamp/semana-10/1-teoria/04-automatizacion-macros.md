# 🤖 Automatización: macros y session handling

<img src="../0-assets/04-session-handling.svg" alt="Session handling" width="100%">

---

## 🎯 Objetivos de aprendizaje

- Usar match & replace para modificar tráfico automáticamente
- Crear macros para secuencias repetitivas
- Configurar session handling rules
- Mantener la sesión viva durante ataques automatizados

---

## 📚 Match & replace

**Proxy → Options → Match and Replace** reescribe cada petición o respuesta al vuelo. Usos:

- Forzar un `User-Agent` móvil en todo el tráfico.
- Cambiar siempre `role=user` por `role=admin` para probar privilegios.
- Añadir una cabecera a todas las peticiones.
- Quitar cabeceras de seguridad de las respuestas para probar en local.

Es una regla global: se aplica sin que tengas que tocar cada petición.

---

## 🎬 Macros

Una **macro** es una secuencia de una o más peticiones que Burp reproduce automáticamente. Sirve para automatizar pasos previos, por ejemplo:

- Obtener un **token CSRF** fresco antes de cada petición.
- **Iniciar sesión** de nuevo cuando la sesión caduca.
- Pasar por un flujo de varios pasos.

Se definen en **Project options → Sessions → Macros**, grabando las peticiones una vez.

---

## 🔄 Session handling rules

El problema: durante una fuerza bruta con Intruder, la **sesión caduca** y todas las peticiones empiezan a fallar. Las **session handling rules** lo resuelven:

```
Regla: "Si la respuesta contiene 'Sesión expirada',
        ejecuta la macro de login y reintenta"
```

Se configura en **Project options → Sessions → Session Handling Rules**, asociando:

- **Scope**: a qué herramientas y URLs aplica (Intruder, Repeater...).
- **Actions**: ejecutar macro, usar cookies del jar, etc.

Así un ataque largo mantiene la autenticación sin intervención manual.

---

## 🧰 El flujo completo de un pentest web con Burp

```
1. Navegar el objetivo  → Site map + Scope
2. Descubrir parámetros → Param Miner
3. Probar control acceso → Autorize
4. Atacar un punto     → Repeater (a mano) → Intruder/Turbo (a escala)
5. Vulnerabilidades ciegas → Collaborator / interactsh
6. Mantener sesión     → Macros + Session handling
7. Documentar          → Logger++ + capturas → informe
```

> 💡 Ninguna herramienta sustituye el criterio. Burp automatiza el trabajo mecánico; tú decides qué probar y cómo interpretarlo.

---

## ✅ Comprueba que entendiste

1. ¿Qué hace una regla de match & replace y da un ejemplo ofensivo?
2. ¿Qué problema resuelven las session handling rules en un ataque largo?
3. ¿Para qué sirve una macro en un flujo con token CSRF?

[← Extensiones](03-extensiones.md) · [Ejercicios →](../2-ejercicios/01-intruder-avanzado.md)