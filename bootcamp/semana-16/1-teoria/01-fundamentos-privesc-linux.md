# 🐧 Fundamentos de la escalada en Linux

<img src="../0-assets/01-privesc-objetivo.svg" alt="Objetivo de la escalada" width="100%">

---

## 🎯 Objetivos de aprendizaje

- Entender qué es la escalada de privilegios
- Conocer el modelo de usuarios y permisos de Linux
- Reconocer los permisos SUID/SGID
- Empezar a enumerar un sistema desde dentro

---

## 📚 ¿Qué es la escalada de privilegios?

Tras obtener una shell (semanas 13-14), casi siempre eres un usuario **sin privilegios** (`www-data`, un usuario normal). La **escalada de privilegios** (*privesc*) es pasar de ese acceso limitado a **root** (control total).

```
shell inicial (www-data) → escalada → root
```

- **Escalada vertical**: de usuario normal a root (lo de esta semana).
- **Escalada horizontal**: a otro usuario del mismo nivel (a veces un paso intermedio).

---

## 👥 Usuarios y permisos en Linux

- **root** (UID 0): puede todo.
- **Usuarios normales** (UID ≥ 1000): limitados.
- **Cuentas de servicio** (`www-data`, `mysql`): para procesos.

Cada archivo tiene permisos para **dueño**, **grupo** y **otros** (`rwx`). El truco de la escalada es encontrar algo que corra **como root** pero que **tú** puedas controlar.

---

## 🔑 SUID y SGID: el corazón del privesc

Un binario con el bit **SUID** se ejecuta con los privilegios de su **dueño**, no de quien lo ejecuta. Si el dueño es root, **cualquiera** que lo ejecute actúa como root durante esa ejecución.

```bash
# Buscar binarios SUID
find / -perm -4000 -type f 2>/dev/null
# SGID (grupo)
find / -perm -2000 -type f 2>/dev/null
```

Un `-rwsr-xr-x root root` (la `s`) es SUID de root. Si ese binario permite ejecutar comandos, leer archivos o escribir, es un camino a root.

> 💡 **GTFOBins** (gtfobins.github.io) lista, por binario, cómo abusar de un SUID o un sudo para escalar. Es tu primer recurso.

---

## 🔎 Empezar a enumerar

La escalada es **90 % enumeración**. Lo primero al llegar a un sistema:

```bash
id                      # ¿quién soy? ¿qué grupos?
sudo -l                 # ¿qué puedo ejecutar como sudo?
uname -a                # versión del kernel
cat /etc/os-release     # distribución
find / -perm -4000 -type f 2>/dev/null    # SUID
ls -la /home            # otros usuarios
cat /etc/crontab        # tareas programadas
```

Cada respuesta abre un vector. La metodología sistemática (teoría 04) no deja huecos.

---

## 🧭 El mapa de vectores

```
Escalada en Linux
├── sudo mal configurado      (teoría 02)
├── binarios SUID/SGID        (teoría 02)
├── cron jobs                 (teoría 02)
├── PATH hijacking            (teoría 02)
├── capabilities              (teoría 02)
├── archivos escribibles      (teoría 02)
├── kernel vulnerable         (teoría 03)
└── servicios como root       (teoría 03)
```

---

## ✅ Comprueba que entendiste

1. ¿Qué diferencia la escalada vertical de la horizontal?
2. ¿Qué hace el bit SUID y por qué es peligroso en un binario de root?
3. ¿Por qué se dice que la escalada es sobre todo enumeración?

[← Volver a la semana](../README.md) · [Siguiente: Vectores comunes →](02-vectores-comunes.md)