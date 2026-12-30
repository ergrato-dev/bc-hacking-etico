# 🏋️ Ejercicio 04: Kernel y cadena completa

**Tiempo:** 55 min · **Blanco:** una VM de VulnHub/TryHackMe de dificultad fácil

---

## 🎯 Objetivo

Escalar a root de principio a fin, encadenando los pasos.

## Paso 1: Entrada

Parte de una shell de usuario sin privilegios (tu explotación de semanas 13-14 o la que da la sala).

**Responde:**
- ¿Con qué usuario empiezas?

## Paso 2: Enumera y prioriza

Usa linpeas + enumeración manual (ejercicio 01).

**Responde:**
- ¿Qué vectores candidatos hay? ¿Cuál eliges y por qué?

## Paso 3: Escala

Explota el vector elegido (sudo, SUID, cron, caps o, si no hay otro, kernel).

**Responde:**
- ¿Llegaste a root? Verifica con `id` y lee `/root/root.txt` o `/etc/shadow`.

## Paso 4: Kernel como último recurso

Si no hubo vector de configuración:

```bash
uname -a
searchsploit linux kernel <version>
# Lee el exploit antes de ejecutarlo; trabaja solo en la VM
```

**Responde:**
- ¿Por qué el kernel es el último recurso? ¿Qué riesgo tiene?

## Paso 5: La cadena

Crea `cadena-privesc.md`: usuario inicial → enumeración → vector → root, con el comando de cada paso.

**Responde:**
- ¿Qué único cambio de configuración habría impedido tu escalada?

---

## ✅ Al terminar

- [ ] Escalé a root en una VM completa
- [ ] Prioricé configuración sobre kernel
- [ ] Documenté la cadena de escalada

[← cron y PATH](03-cron-path-caps.md) · [Proyecto →](../3-proyecto/proyecto-privesc-linux.md)