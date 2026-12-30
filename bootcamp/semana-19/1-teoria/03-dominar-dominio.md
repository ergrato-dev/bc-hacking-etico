# 👑 Dominar el dominio

<img src="../0-assets/03-dcsync.svg" alt="DCSync y Golden Ticket" width="100%">

---

## 🎯 Objetivos de aprendizaje

- Volcar los hashes del dominio con DCSync
- Entender el Golden Ticket
- Reconocer la persistencia en AD
- Cerrar la cadena de ataque

---

## 📚 El objetivo final: el dominio

Tras el movimiento lateral llegas a una cuenta con derechos sobre el DC. Ahora **dominas** el dominio: puedes extraer **todos** los hashes y mantener el acceso.

---

## 🩸 DCSync

Ciertas cuentas (Domain Admins, o cualquiera con el derecho de **replicación**) pueden pedir al DC que les **replique** los datos de un usuario, incluido su hash, **sin tocar el DC directamente**. Esto es **DCSync**:

```bash
# Volcar el hash de un usuario (o de todos)
impacket-secretsdump empresa.local/administrador:clave@DC_IP
# Dirigido a krbtgt
impacket-secretsdump -just-dc-user krbtgt empresa.local/admin@DC_IP
```

Con DCSync obtienes el hash de **krbtgt** y de **todos** los usuarios del dominio. Es el final de la partida.

---

## 🏆 Golden Ticket

Con el hash de **krbtgt** (de DCSync), fabricas un **Golden Ticket**: un TGT válido para **cualquier** usuario, incluido Domain Admin, firmado por la propia krbtgt. Es acceso total y persistente:

```bash
impacket-ticketer -nthash <hash_krbtgt> -domain-sid <SID> -domain empresa.local administrador
export KRB5CCNAME=administrador.ccache
# ahora eres Domain Admin en cualquier equipo
```

Un **Silver Ticket** es el equivalente para un servicio concreto (con el hash de su cuenta).

---

## 🕳️ Persistencia en AD

Un atacante que domina el dominio quiere **mantener** el acceso:

| Técnica | Qué hace |
| --- | --- |
| **Golden Ticket** | TGT falso duradero |
| **DCSync periódico** | Re-obtener hashes nuevos |
| **Cuentas ocultas / ACL** | Puertas traseras en permisos |

> ⚠️ En un pentest **no** instalas persistencia real sin acordarlo: dominar el dominio se **demuestra** (una captura con el hash de krbtgt o acceso al DC), no se abusa. La persistencia se menciona en el informe como riesgo, no se deja puesta.

---

## 🔁 Remediación tras un compromiso

Si krbtgt se compromete, **rotar su contraseña dos veces** (invalida los Golden Tickets). Un dominio verdaderamente comprometido a veces se reconstruye: la confianza en krbtgt es total.

---

## ✅ Comprueba que entendiste

1. ¿Qué permite DCSync y por qué es tan grave?
2. ¿Por qué un Golden Ticket da acceso duradero?
3. ¿Qué se hace con krbtgt tras un compromiso?

[← Movimiento lateral](02-movimiento-lateral.md) · [Siguiente: Defensa y reporte →](04-defensa-reporte.md)