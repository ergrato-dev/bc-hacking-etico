# 🐚 Payloads y Meterpreter

<img src="../0-assets/03-meterpreter.svg" alt="Meterpreter" width="100%">

---

## 🎯 Objetivos de aprendizaje

- Distinguir tipos de payload (bind/reverse, staged/stageless)
- Entender qué es Meterpreter y por qué es especial
- Usar los comandos clave de Meterpreter
- Elegir el payload adecuado

---

## 📚 ¿Qué es un payload?

El **payload** es el código que se ejecuta **después** de que el exploit funcione. Determina qué control obtienes: una shell simple, una Meterpreter, añadir un usuario, etc.

---

## 🔀 Bind vs reverse

| Tipo | Quién conecta | Cuándo |
| --- | --- | --- |
| **Bind shell** | **Tú** te conectas al objetivo (abre un puerto) | Si puedes alcanzar al objetivo directamente |
| **Reverse shell** | El **objetivo** se conecta a ti | Casi siempre: evade firewalls de entrada |

La **reversa** es la norma: los firewalls bloquean conexiones entrantes al objetivo, pero suelen permitir las **salientes**. Por eso necesitas `LHOST` (tu IP).

```
Bind:    tú ──conecta──► objetivo:4444
Reverse: objetivo ──conecta──► tú:4444   ← evade firewall de entrada
```

---

## 📦 Staged vs stageless

| Tipo | Cómo | Nombre |
| --- | --- | --- |
| **Staged** | Envía un pequeño *stager* que descarga el resto | `.../meterpreter/reverse_tcp` |
| **Stageless** | Envía el payload completo de una vez | `.../meterpreter_reverse_tcp` |

Los **staged** (con `/`) son más pequeños y flexibles; los **stageless** (con `_`), más robustos en redes inestables.

---

## 🦾 Meterpreter

**Meterpreter** es el payload estrella: una shell avanzada que vive en **memoria** (difícil de detectar), cifrada, con decenas de comandos integrados. Mucho más que una shell del sistema.

```
# Información
sysinfo                 # datos del sistema
getuid                  # ¿quién soy?
getprivs                # privilegios

# Archivos
pwd / ls / cd / cat     # navegar
download <archivo>      # descargar del objetivo
upload <archivo>        # subir al objetivo

# Control
shell                   # shell del sistema
ps                      # procesos
migrate <pid>           # migrar a otro proceso (estabilidad/sigilo)
hashdump                # volcar hashes (requiere privilegios)
screenshot              # captura de pantalla
```

> 💡 `migrate` es clave: mover Meterpreter a un proceso estable (p. ej. `explorer.exe`) evita perder la sesión si el proceso explotado muere.

---

## 🎯 Elegir el payload

- ¿Alcanzas al objetivo? Si no, **reverse**.
- ¿Red estable? Staged suele bastar; si no, stageless.
- ¿Quieres funciones avanzadas? **Meterpreter**.
- ¿Entorno restringido donde Meterpreter no corre? Shell simple (`shell/reverse_tcp`).

---

## ✅ Comprueba que entendiste

1. ¿Por qué una reverse shell evade el firewall del objetivo?
2. ¿Qué diferencia un payload staged de uno stageless?
3. ¿Qué hace `migrate` y por qué importa?

[← Flujo de explotación](02-flujo-explotacion.md) · [Siguiente: msfvenom y auxiliares →](04-msfvenom-auxiliares.md)