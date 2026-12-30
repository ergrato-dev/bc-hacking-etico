# 🔗 Persistencia

<img src="../0-assets/02-persistencia.svg" alt="Persistencia" width="100%">

---

## 🎯 Objetivos de aprendizaje

- Entender por qué un atacante busca persistencia
- Conocer técnicas de persistencia en Linux y Windows
- Reconocer su huella para detectarlas
- Aplicar la ética de la persistencia en un pentest

---

## 📚 Mantener el acceso

Un reinicio, un cambio de contraseña o un parche pueden **cerrar** tu punto de entrada. La **persistencia** es dejar un mecanismo que te devuelva el acceso sin repetir todo el ataque. Para el atacante es seguro; para el defensor, lo que hay que **encontrar y eliminar**.

---

## 🐧 Persistencia en Linux

| Técnica | Cómo |
| --- | --- |
| **Clave SSH** | Añadir tu clave pública a `~/.ssh/authorized_keys` |
| **Cron** | Una tarea que reconecta periódicamente |
| **Servicio systemd** | Un servicio que lanza una reverse shell al arrancar |
| **Usuario nuevo** | Crear una cuenta (ruidoso) |
| **Bash profile** | Código en `.bashrc` / `.profile` |

```bash
# Ejemplo: clave SSH (la más limpia)
echo "ssh-ed25519 AAAA... atacante" >> ~/.ssh/authorized_keys
```

---

## 🪟 Persistencia en Windows

| Técnica | Cómo |
| --- | --- |
| **Tarea programada** | `schtasks` que ejecuta al iniciar sesión |
| **Clave Run del registro** | `HKCU\...\Run` lanza un binario al logon |
| **Servicio** | Un servicio que arranca tu payload |
| **Golden Ticket** | Persistencia en el dominio (semana 19) |
| **Startup folder** | Un acceso directo en Inicio |

```cmd
schtasks /create /tn "Updater" /tr "C:\payload.exe" /sc onlogon
```

---

## 🔎 Detectarla (el lado defensivo)

Cada técnica deja una **huella**. El defensor la busca:

| Persistencia | Dónde se ve |
| --- | --- |
| Cron/schtasks | Listado de tareas programadas |
| Clave SSH | Cambios en `authorized_keys` |
| Registro Run | Entradas nuevas en `Run` |
| Servicio | Servicios no estándar |

Herramientas como **autoruns** (Windows) o una auditoría de cron/systemd (Linux) revelan la mayoría. Un buen informe de pentest **lista** la persistencia que dejó para que el cliente la verifique.

---

## ⚖️ Ética de la persistencia

> ⚠️ En un pentest, la persistencia se **acuerda** y se **documenta**. No dejes mecanismos vivos al terminar: cada uno es una puerta trasera real. Se instala para demostrar la técnica, se registra en el informe y se **elimina** en la limpieza (teoría 04). Una persistencia olvidada es una brecha que tú creaste.

---

## ✅ Comprueba que entendiste

1. ¿Por qué un atacante busca persistencia?
2. Da una técnica de persistencia en Linux y una en Windows.
3. ¿Qué debe hacer un pentester con la persistencia que instaló?

[← Objetivos](01-objetivos-postexplotacion.md) · [Siguiente: Pivoting →](03-pivoting.md)