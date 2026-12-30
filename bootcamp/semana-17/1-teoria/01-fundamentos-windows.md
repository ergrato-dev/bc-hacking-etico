# 🪟 Fundamentos de la escalada en Windows

<img src="../0-assets/01-windows-privesc.svg" alt="Escalada en Windows" width="100%">

---

## 🎯 Objetivos de aprendizaje

- Entender el modelo de seguridad de Windows
- Conocer SYSTEM, los tokens y los privilegios
- Reconocer el papel de UAC
- Empezar a enumerar un Windows desde dentro

---

## 📚 El objetivo: SYSTEM

En Windows, la cuenta todopoderosa no es «Administrador», sino **NT AUTHORITY\SYSTEM**: el equivalente a root, con control total de la máquina. La escalada va de un usuario limitado a **Administrador** o directamente a **SYSTEM**.

```
usuario limitado → Administrador → SYSTEM
```

---

## 👥 Usuarios, grupos y tokens

- **Usuarios y grupos**: `Administradores`, `Usuarios`, cuentas de servicio.
- **Tokens de acceso**: cada proceso lleva un *token* que describe su identidad y **privilegios**. Robar o suplantar un token de más nivel es un camino clásico (teoría 03).
- **SID**: identificador de seguridad de cada cuenta.

---

## 🎖️ Privilegios peligrosos

Ciertos **privilegios** de un token permiten escalar. Mira los tuyos con:

```cmd
whoami /priv
```

| Privilegio | Por qué escala |
| --- | --- |
| **SeImpersonatePrivilege** | Suplantar tokens → ataques «potato» → SYSTEM |
| **SeAssignPrimaryToken** | Similar; asignar tokens |
| **SeBackup / SeRestore** | Leer/escribir cualquier archivo (SAM, SYSTEM) |
| **SeDebugPrivilege** | Depurar procesos, volcar LSASS |
| **SeTakeOwnership** | Apropiarse de objetos |

`SeImpersonatePrivilege` es muy común en cuentas de servicio (IIS, SQL) y lleva a SYSTEM casi siempre (teoría 03).

---

## 🛡️ UAC

El **Control de cuentas de usuario** (UAC) hace que, aun siendo administrador, los procesos corran con privilegios **reducidos** hasta que elevas. Un administrador «sin elevar» no es SYSTEM. Hay técnicas de **UAC bypass** para elevar sin el diálogo (teoría 03).

---

## 🔎 Enumeración inicial

Lo primero al llegar a un Windows:

```cmd
whoami /all                 ← usuario, grupos, privilegios
systeminfo                  ← versión, parches (hotfix)
net user                    ← usuarios locales
net localgroup administradores
ipconfig /all
```

```powershell
# PowerShell
Get-LocalUser
Get-Process
```

`systeminfo` lista los **hotfix** instalados: con ellos y la versión, se buscan exploits de parches faltantes (**wesng**, **Watson**).

---

## 🧭 El mapa de vectores

```
Escalada en Windows
├── servicios mal configurados   (teoría 02)
├── rutas sin comillas           (teoría 02)
├── permisos de servicio débiles (teoría 02)
├── AlwaysInstallElevated         (teoría 02)
├── credenciales guardadas        (teoría 02)
├── token impersonation (potato)  (teoría 03)
├── UAC bypass                     (teoría 03)
└── exploits de parches faltantes (teoría 03)
```

---

## ✅ Comprueba que entendiste

1. ¿Qué cuenta es el «root» de Windows?
2. ¿Qué revela `whoami /priv` y por qué importa SeImpersonate?
3. ¿Por qué un administrador «sin elevar» no es todopoderoso?

[← Volver a la semana](../README.md) · [Siguiente: Servicios y configuración →](02-servicios-config.md)