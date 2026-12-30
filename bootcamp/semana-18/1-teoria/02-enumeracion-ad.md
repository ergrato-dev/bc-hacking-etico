# 🔎 Enumeración de Active Directory

<img src="../0-assets/02-enum-ad.svg" alt="Enumeración de AD" width="100%">

---

## 🎯 Objetivos de aprendizaje

- Enumerar usuarios, grupos y equipos del dominio
- Usar herramientas con y sin credenciales
- Encontrar los caminos hacia Domain Admin
- Entender qué buscar

---

## 📚 Por qué enumerar

AD es grande y complejo. Antes de atacar necesitas un **mapa**: quién es quién, qué grupos existen, qué equipos hay y, sobre todo, **qué caminos** llevan a Domain Admin. La enumeración es el 80 % del ataque a AD.

---

## 🚪 Sin credenciales (acceso a la red)

Desde la red, aun sin credenciales, se obtiene mucho:

```bash
# Enumerar el dominio y usuarios por SMB/RPC
enum4linux-ng -A 192.168.56.X
nxc smb 192.168.56.X -u '' -p ''        # sesión nula
# Usuarios por fuerza de RID
nxc smb 192.168.56.X -u guest -p '' --rid-brute
```

A veces una **sesión nula** o la cuenta `guest` revelan la lista de usuarios: base para el password spraying (semana 15).

---

## 🔑 Con credenciales (un usuario del dominio)

Con **cualquier** usuario del dominio (aunque sea sin privilegios), la enumeración es total:

```bash
# Usuarios, grupos, equipos, políticas
nxc smb DC_IP -u usuario -p clave --users --groups
nxc ldap DC_IP -u usuario -p clave --query ...
# Herramienta clásica
rpcclient -U usuario DC_IP
```

Un solo usuario de dominio ve **toda** la estructura: es el poder (y el riesgo) de AD.

---

## 🩸 BloodHound: los caminos ocultos

**BloodHound** es la herramienta clave. Recolecta datos de AD y los muestra como un **grafo**: nodos (usuarios, equipos, grupos) y aristas (relaciones y permisos). Revela caminos **no obvios** hacia Domain Admin.

```bash
# Recolectar con SharpHound / bloodhound-python
bloodhound-python -u usuario -p clave -d empresa.local -ns DC_IP -c all
# Cargar el resultado en BloodHound y consultar:
#   "Shortest paths to Domain Admins"
```

BloodHound encuentra, por ejemplo: *ana* puede cambiar la contraseña de *luis*, que es admin local de un equipo donde está logueada *marta*, que es Domain Admin. Un camino que a mano no verías.

---

## 🎯 Qué buscar

| Objetivo | Por qué |
| --- | --- |
| Usuarios Kerberoastables (SPN) | Ataque Kerberoasting (semana 19) |
| Usuarios AS-REP roasteables | Ataque AS-REP (semana 19) |
| Admins locales y de dominio | Objetivos y caminos |
| Equipos y sus sesiones | Dónde hay credenciales valiosas |
| Permisos peligrosos (ACL) | Caminos de escalada |
| GPO mal configuradas | Ejecución de código |

---

## ✅ Comprueba que entendiste

1. ¿Qué se puede enumerar sin credenciales en AD?
2. ¿Por qué un solo usuario de dominio ve toda la estructura?
3. ¿Qué muestra BloodHound que a mano no verías?

[← Fundamentos](01-fundamentos-ad.md) · [Siguiente: Kerberos →](03-kerberos.md)