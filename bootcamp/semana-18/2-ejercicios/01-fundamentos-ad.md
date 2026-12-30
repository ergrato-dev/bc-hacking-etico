# 🏋️ Ejercicio 01: Primer contacto con AD

**Tiempo:** 50 min · **Blanco:** sala de Active Directory (TryHackMe/HackTheBox) o laboratorio AD propio

> ⚖️ Solo laboratorios AD autorizados. Nunca un dominio corporativo real sin contrato.

---

## 🎯 Objetivo

Entender la estructura de un dominio y conectarte a él.

## Paso 1: Monta o conéctate a un laboratorio AD

Opciones: sala de TryHackMe/HackTheBox, o tu propio DC en una VM (Windows Server + usuarios).

**Responde:**
- ¿Cuál es el nombre del dominio? ¿Cuál es la IP del DC?

## Paso 2: Identifica el DC

```bash
nmap -p 88,389,445,636,3268 192.168.56.X
```

**Responde:**
- ¿Qué puertos confirman que es un DC? (88 Kerberos, 389 LDAP, 445 SMB).

## Paso 3: Mapa mental

Dibuja la estructura: dominio, DC, OU, usuarios, grupos que conozcas.

**Responde:**
- ¿Qué grupo controla el dominio entero?

## Paso 4: Protocolos

**Responde:**
- ¿Qué dos protocolos de autenticación usa el dominio y en qué se diferencian?

---

## ✅ Al terminar

- [ ] Me conecté a un laboratorio AD
- [ ] Identifiqué el DC por sus puertos
- [ ] Entiendo la estructura básica

[← Teoría](../1-teoria/04-postura-defensiva.md) · [Siguiente: Enumeración →](02-enumeracion.md)