# 🏋️ Ejercicio 04: Cadena completa con limpieza

**Tiempo:** 55 min · **Blanco:** una VM de laboratorio

---

## 🎯 Objetivo

Encadenar la post-explotación completa y limpiar de forma responsable.

## Paso 1: Parte de acceso + escalada

Usa una VM donde ya tengas root/SYSTEM (semanas 16-17).

**Responde:**
- ¿Con qué privilegio empiezas?

## Paso 2: Post-explotación

Encadena: recolección → persistencia → (pivoting si hay red) → exfiltración de muestra.

**Responde:**
- Documenta cada paso con su comando.

## Paso 3: Inventario de artefactos

Lista TODO lo que dejaste: claves, tareas, herramientas subidas, archivos temporales, cuentas.

**Responde:**
- ¿Cuántos artefactos creaste?

## Paso 4: Limpieza

Elimina cada artefacto del inventario.

```bash
rm -f /tmp/linpeas.sh /tmp/muestra.tgz /tmp/chisel
# quita persistencia, cuentas, etc.
```

**Responde:**
- Verifica que no queda nada. ¿Por qué **no** borras los logs del sistema?

## Paso 5: El registro

Crea `post-explotacion.md` con la cadena, los artefactos y la limpieza.

**Responde:**
- ¿Por qué el informe debe listar lo que instalaste y quitaste?

---

## ✅ Al terminar

- [ ] Encadené la post-explotación completa
- [ ] Inventarié todos los artefactos
- [ ] Limpié de forma responsable y lo documenté

[← Exfiltración](03-exfiltracion.md) · [Proyecto →](../3-proyecto/proyecto-postexplotacion.md)