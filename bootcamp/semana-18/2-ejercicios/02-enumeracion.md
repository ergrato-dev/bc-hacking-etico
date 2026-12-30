# 🏋️ Ejercicio 02: Enumeración con y sin credenciales

**Tiempo:** 60 min · **Blanco:** laboratorio AD autorizado

---

## 🎯 Objetivo

Enumerar el dominio con NetExec y herramientas clásicas.

## Paso 1: Sin credenciales

```bash
enum4linux-ng -A 192.168.56.X
nxc smb 192.168.56.X -u '' -p ''
nxc smb 192.168.56.X -u guest -p '' --rid-brute
```

**Responde:**
- ¿Obtuviste alguna lista de usuarios sin credenciales?

## Paso 2: Con un usuario de dominio

Con credenciales de bajo privilegio (las que da la sala):

```bash
nxc smb DC_IP -u usuario -p clave --users
nxc smb DC_IP -u usuario -p clave --groups
nxc smb DC_IP -u usuario -p clave --shares
```

**Responde:**
- ¿Cuántos usuarios y grupos hay? ¿Qué recursos compartidos ves?

## Paso 3: Usuarios interesantes

```bash
# Usuarios con SPN (Kerberoastables)
nxc ldap DC_IP -u usuario -p clave --kerberoasting salida.txt
# Usuarios AS-REP roasteables
nxc ldap DC_IP -u usuario -p clave --asreproast asrep.txt
```

**Responde:**
- ¿Hay cuentas Kerberoastables o AS-REP roasteables? (Las atacarás en la semana 19).

## Paso 4: Documenta

**Responde:**
- Lista las cuentas sensibles y los recursos que encontraste.

---

## ✅ Al terminar

- [ ] Enumeré sin y con credenciales
- [ ] Listé usuarios, grupos y shares
- [ ] Identifiqué cuentas atacables

[← Fundamentos AD](01-fundamentos-ad.md) · [Siguiente: BloodHound →](03-bloodhound.md)