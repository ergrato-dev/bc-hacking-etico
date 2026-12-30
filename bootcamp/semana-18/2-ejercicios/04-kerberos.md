# 🏋️ Ejercicio 04: Entender Kerberos

**Tiempo:** 50 min · **Blanco:** laboratorio AD + teoría

---

## 🎯 Objetivo

Afianzar el flujo de Kerberos y preparar los ataques de la semana 19.

## Paso 1: El flujo

Con la teoría 03, dibuja el flujo completo: AS-REQ, AS-REP, TGS-REQ, TGS-REP, AP-REQ.

**Responde:**
- ¿En qué paso se obtiene el TGT? ¿En cuál el TGS?

## Paso 2: SPN en el dominio

```bash
nxc ldap DC_IP -u usuario -p clave --kerberoasting kerb.txt
# o con impacket
impacket-GetUserSPNs -dc-ip DC_IP empresa.local/usuario:clave
```

**Responde:**
- ¿Qué cuentas tienen SPN? ¿Por qué son Kerberoastables?

## Paso 3: El hash del TGS

Observa el hash que devuelve GetUserSPNs (no lo crackees aún, eso es la semana 19).

**Responde:**
- ¿Con qué clave está cifrado ese TGS? ¿Por qué eso permite crackearlo offline?

## Paso 4: krbtgt

**Responde:**
- ¿Qué pasaría si un atacante obtuviera el hash de krbtgt? ¿Qué es un Golden Ticket?

## Paso 5: Defensa

**Responde:**
- ¿Qué defensa simple haría inútil el Kerberoasting de una cuenta de servicio?

---

## ✅ Al terminar

- [ ] Reproduje el flujo de Kerberos
- [ ] Identifiqué cuentas con SPN
- [ ] Entiendo por qué el TGS se crackea offline

[← BloodHound](03-bloodhound.md) · [Proyecto →](../3-proyecto/proyecto-enumeracion-ad.md)