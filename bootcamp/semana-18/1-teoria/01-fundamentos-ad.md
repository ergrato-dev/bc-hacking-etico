# 🏛️ Fundamentos de Active Directory

<img src="../0-assets/01-ad-estructura.svg" alt="Estructura de Active Directory" width="100%">

---

## 🎯 Objetivos de aprendizaje

- Entender qué es Active Directory y por qué importa
- Conocer dominios, bosques, OU y objetos
- Reconocer el papel del controlador de dominio
- Situar AD en un pentest

---

## 📚 ¿Qué es Active Directory?

**Active Directory (AD)** es el sistema de Microsoft para gestionar, de forma **centralizada**, los usuarios, equipos y recursos de una red Windows corporativa. En vez de administrar cada máquina por separado, todo se controla desde el **dominio**.

Casi toda empresa mediana o grande usa AD. Por eso es **el** objetivo del pentest interno: comprometer el dominio es comprometer la organización entera.

---

## 🧱 Los componentes

| Componente | Qué es |
| --- | --- |
| **Dominio** | Agrupación lógica de usuarios, equipos y recursos (`empresa.local`) |
| **Controlador de dominio (DC)** | El servidor que ejecuta AD y autentica a todos |
| **Bosque** | Conjunto de dominios que comparten confianza |
| **Unidad organizativa (OU)** | Contenedor para organizar objetos (como carpetas) |
| **Objetos** | Usuarios, equipos, grupos, impresoras... |
| **Directiva de grupo (GPO)** | Reglas y configuración aplicadas a OU/dominio |

```
Bosque
└── Dominio (empresa.local)
    ├── DC (controlador)
    ├── OU: Ventas
    │   ├── usuario: ana
    │   └── equipo: PC-VENTAS-01
    └── OU: TI
        └── grupo: Administradores de dominio
```

---

## 👑 El controlador de dominio

El **DC** es el corazón de AD: guarda la base de datos **NTDS.dit** (todos los hashes del dominio) y autentica cada inicio de sesión. **Controlar el DC = controlar el dominio.** Por eso es el objetivo final.

Las cuentas más valiosas:

| Cuenta/grupo | Poder |
| --- | --- |
| **Domain Admins** | Administran todo el dominio |
| **Enterprise Admins** | Todo el bosque |
| **krbtgt** | Cuenta que firma los tickets Kerberos (semana 19) |

---

## 🔐 Autenticación: NTLM y Kerberos

AD autentica con dos protocolos:

- **NTLM**: el antiguo, basado en hashes (semana 15). Vulnerable a pass-the-hash y relay.
- **Kerberos**: el moderno, basado en **tickets**. Más seguro, pero con sus propios ataques (Kerberoasting, semana 19).

Entender ambos es clave para los ataques de la semana 19.

---

## 🎯 AD en el pentest

```
1. Comprometer una máquina (semanas 13-17)
2. Enumerar el dominio (esta semana)
3. Moverse lateralmente y escalar (semana 19)
4. Comprometer el DC → Domain Admin
```

Esta semana es el paso 2: **enumerar** para entender el terreno antes de atacar.

---

## ✅ Comprueba que entendiste

1. ¿Por qué AD es el objetivo del pentest interno?
2. ¿Qué guarda el DC y por qué controlarlo es controlar el dominio?
3. ¿Qué dos protocolos de autenticación usa AD?

[← Volver a la semana](../README.md) · [Siguiente: Enumeración →](02-enumeracion-ad.md)