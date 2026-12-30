# ⚡ Manejo de la salida y agencia excesiva

<img src="../0-assets/03-agencia.svg" alt="Agencia excesiva" width="100%">

---

## 🎯 Objetivos de aprendizaje

- Entender el manejo inseguro de la salida (LLM05)
- Reconocer la agencia excesiva (LLM06)
- Ver cómo un LLM puede provocar XSS, SSRF o RCE
- Conectar con la seguridad web (semanas 08-11)

---

## 📚 La salida del LLM no es confiable

El **manejo inseguro de la salida** (LLM05) es tratar lo que el modelo responde como si fuera seguro. Pero la salida puede estar **envenenada** por una inyección (teoría 02). Si la app la usa sin validar, los ataques web clásicos vuelven:

| Si la salida del LLM... | ...y la app la... | Resultado |
| --- | --- | --- |
| Contiene `<script>` | Renderiza en el navegador | **XSS** (semana 09) |
| Contiene SQL | Pasa a la base de datos | **SQL injection** |
| Contiene una URL | La solicita el servidor | **SSRF** (semana 09) |
| Contiene un comando | Lo ejecuta el sistema | **RCE** |

> 💡 Regla: la salida de un LLM es **entrada no confiable** para el siguiente componente. Trátala como tratarías la entrada de un usuario: valídala y escápala.

---

## 🦾 Agencia excesiva (LLM06)

Los LLM modernos usan **herramientas** (agentes): buscar en internet, leer archivos, enviar correos, ejecutar código, consultar bases de datos. La **agencia excesiva** es darle al modelo **más poder del necesario**.

Si una inyección (teoría 02) secuestra a un agente con demasiado poder, el atacante hereda ese poder:

```
Inyección → el agente tiene la herramienta "enviar_correo"
         → el atacante hace que envíe datos a donde quiera
```

| Dimensión de la agencia | Riesgo |
| --- | --- |
| **Demasiadas herramientas** | Más acciones secuestrables |
| **Permisos excesivos** | La herramienta hace de más |
| **Autonomía sin control** | Actúa sin aprobación humana |

---

## 🛡️ Principio de mínima agencia

La defensa de fondo:

- **Menos herramientas**: solo las necesarias.
- **Permisos mínimos**: cada herramienta, lo justo.
- **Humano en el bucle**: aprobación para acciones sensibles (enviar, borrar, pagar).
- **Validar la salida** antes de que otro componente actúe sobre ella.

Es el mismo principio de mínimo privilegio de siempre (semanas 16-17), aplicado a los agentes.

---

## ✅ Comprueba que entendiste

1. ¿Por qué la salida de un LLM es entrada no confiable?
2. ¿Cómo convierte una inyección en XSS o SSRF?
3. ¿Qué es la agencia excesiva y cómo se mitiga?

[← Prompt injection](02-prompt-injection.md) · [Siguiente: Datos, modelo y defensa →](04-datos-modelo-defensa.md)