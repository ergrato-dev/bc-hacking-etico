# 🧬 Exploits de kernel y servicios

<img src="../0-assets/03-kernel.svg" alt="Exploits de kernel" width="100%">

---

## 🎯 Objetivos de aprendizaje

- Identificar un kernel vulnerable
- Entender los riesgos de los exploits de kernel
- Abusar de servicios que corren como root
- Saber cuándo evitar un exploit de kernel

---

## 📚 El kernel como vector

El **kernel** corre con máximos privilegios. Una vulnerabilidad en él permite pasar de usuario normal a root directamente. Primero, identifica la versión:

```bash
uname -a
cat /etc/os-release
```

Con la versión, busca exploits:

```bash
searchsploit linux kernel <version>
```

Exploits famosos (conceptualmente): **DirtyCow** (CVE-2016-5195) y **DirtyPipe** (CVE-2022-0847) permitían escribir en archivos de solo lectura y escalar. Son un recordatorio de por qué el **parcheo** importa (semana 12).

---

## ⚠️ El riesgo de los exploits de kernel

Los exploits de kernel son **el último recurso**:

- Pueden **colgar el sistema** (kernel panic): devastador en producción.
- Dependen de la versión **exacta** del kernel y la arquitectura.
- Son **ruidosos** y dejan rastro.

> ⚠️ En un pentest real, un exploit de kernel que tumba un servidor de producción es un incidente grave. Prefiere siempre un vector de configuración (sudo, SUID, cron) antes que el kernel. Si usas kernel, acuérdalo con el cliente.

---

## 🔧 Servicios que corren como root

Muchos servicios corren como root. Si uno es vulnerable o está mal configurado, heredas sus privilegios:

```bash
# ¿Qué corre y como quién?
ps aux | grep root
# Servicios y puertos locales
ss -tlnp
netstat -tlnp 2>/dev/null
```

Casos típicos:

- Un servicio **interno** (solo escucha en `127.0.0.1`) vulnerable, accesible desde tu shell.
- Una base de datos como root con una función de ejecución de comandos.
- Un software de respaldo o monitorización con un fallo conocido.

> 💡 Los servicios que solo escuchan en localhost no se ven desde fuera (semana 07), pero **sí** desde tu shell en el sistema. Enuméralos: suelen estar menos protegidos.

---

## 🔗 Encadenar hacia el kernel

A veces el camino es:

```
usuario → servicio local vulnerable → otro usuario → sudo/SUID → root
```

No siempre hay un salto directo. Enumerar a fondo (teoría 04) revela la cadena.

---

## ✅ Comprueba que entendiste

1. ¿Cómo identificas si el kernel podría ser vulnerable?
2. ¿Por qué un exploit de kernel es el último recurso?
3. ¿Por qué un servicio que solo escucha en localhost sigue siendo un vector?

[← Vectores comunes](02-vectores-comunes.md) · [Siguiente: Automatización →](04-automatizacion-metodologia.md)