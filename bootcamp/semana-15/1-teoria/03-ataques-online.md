# 🌐 Ataques de credenciales en línea

<img src="../0-assets/03-online.svg" alt="Ataques online" width="100%">

---

## 🎯 Objetivos de aprendizaje

- Diferenciar fuerza bruta, spraying y stuffing
- Usar hydra, medusa y ncrack
- Entender los límites de los ataques online
- Conocer las defensas

---

## 📚 Online vs offline

| | Offline (teoría 02) | Online |
| --- | --- | --- |
| Qué atacas | El hash robado | El servicio en vivo |
| Velocidad | Millones/s (tu hardware) | Limitada por la red y el servidor |
| Ruido | Nulo (no tocas el objetivo) | Alto; queda en logs |
| Riesgo | Ninguno al objetivo | Bloqueo de cuentas, alertas |

El ataque **online** prueba credenciales contra el servicio real (SSH, RDP, web, SMB). Es lento y ruidoso, pero no necesitas el hash.

---

## 🎯 Tres estrategias

### Fuerza bruta

Muchas contraseñas contra **un** usuario. Rápido de detectar y de bloquear.

### Password spraying

**Una** contraseña común contra **muchos** usuarios. Evita bloqueos (un intento por cuenta) y es muy efectivo: en cualquier organización grande, alguien usa `Primavera2026!`.

```
spraying: (Primavera2026!) × [ana, luis, marta, ...]
```

### Credential stuffing

Credenciales **filtradas** (de brechas, semana 05) probadas en otros servicios, apostando a la **reutilización**.

---

## 🛠️ Herramientas

**hydra** es la más usada:

```bash
# SSH
hydra -l admin -P rockyou.txt ssh://192.168.56.X

# Formulario web POST
hydra -L usuarios.txt -P claves.txt 192.168.56.X \
  http-post-form "/login:user=^USER^&pass=^PASS^:Invalid"

# RDP
hydra -l administrator -P claves.txt rdp://192.168.56.X
```

| Herramienta | Fuerte en |
| --- | --- |
| **hydra** | Muchos protocolos |
| **medusa** | Paralelismo |
| **ncrack** | Optimizado para RDP/SSH |
| **crackmapexec / nxc** | SMB, spraying en dominios Windows |

### Spraying con NetExec (nxc)

```bash
nxc smb 192.168.56.0/24 -u usuarios.txt -p 'Primavera2026!'
```

---

## 🛡️ Defensas

| Defensa | Frena |
| --- | --- |
| **Límite de intentos / lockout** | Fuerza bruta |
| **MFA / passkeys** | Casi todo (aunque robes la clave) |
| **CAPTCHA** | Automatización |
| **Detección de spraying** | Muchos fallos de distintas cuentas desde una IP |
| **Contraseñas únicas y fuertes** | Stuffing y diccionario |

> ⚠️ El spraying puede **bloquear cuentas** reales de usuarios. En un pentest se acuerda el ritmo y el umbral para no causar una denegación de servicio.

---

## ✅ Comprueba que entendiste

1. ¿Por qué el spraying evita los bloqueos que la fuerza bruta provoca?
2. ¿Qué es el credential stuffing y de qué depende su éxito?
3. ¿Qué defensa neutraliza casi todos estos ataques aunque roben la contraseña?

[← Cracking offline](02-cracking-offline.md) · [Siguiente: Robo y reutilización →](04-robo-reutilizacion.md)