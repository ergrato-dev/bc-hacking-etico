# 🏋️ Ejercicio 01: Recolección y persistencia

**Tiempo:** 60 min · **Blanco:** una VM de laboratorio donde ya tengas acceso (root/SYSTEM)

> ⚖️ Solo tus VMs o salas autorizadas. Elimina al final toda persistencia que instales.

---

## 🎯 Objetivo

Recolectar información valiosa e instalar (y luego quitar) persistencia.

## Paso 1: Recolección

Con acceso a una VM de laboratorio:

```bash
# Linux
cat ~/.bash_history; ls -la ~/.ssh/; find / -name "*.conf" 2>/dev/null | head
# Windows
cmdkey /list & dir C:\Users
```

**Responde:**
- ¿Qué información valiosa encontraste (credenciales, configs, datos)?

## Paso 2: Instala persistencia (Linux)

```bash
# Clave SSH
ssh-keygen -t ed25519 -f lab_key -N ""
cat lab_key.pub >> ~/.ssh/authorized_keys
```

**Responde:**
- Verifica que puedes reconectar con la clave. ¿Por qué esta técnica es «limpia»?

## Paso 3: Instala persistencia (Windows, si aplica)

```cmd
schtasks /create /tn "LabTask" /tr "C:\lab\payload.exe" /sc onlogon
```

**Responde:**
- ¿Dónde aparece la tarea? ¿Cómo la vería un defensor?

## Paso 4: Detéctala

```bash
# Linux: audita
crontab -l; cat ~/.ssh/authorized_keys; systemctl list-units --type=service
# Windows: autoruns o
schtasks /query /tn "LabTask"
```

**Responde:**
- ¿Qué huella dejó cada técnica?

## Paso 5: ELIMÍNALA

```bash
# Quita la clave añadida, la tarea, etc.
schtasks /delete /tn "LabTask" /f
# edita authorized_keys para quitar lab_key
```

**Responde:**
- Confirma que no queda ninguna persistencia. ¿Por qué es obligatorio?

---

## ✅ Al terminar

- [ ] Recolecté información
- [ ] Instalé y detecté persistencia
- [ ] **Eliminé** toda la persistencia

[← Teoría](../1-teoria/04-exfiltracion-limpieza.md) · [Siguiente: Pivoting →](02-pivoting.md)