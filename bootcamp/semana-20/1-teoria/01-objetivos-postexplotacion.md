# 🎯 Objetivos de la post-explotación

<img src="../0-assets/01-fases-post.svg" alt="Fases de la post-explotación" width="100%">

---

## 🎯 Objetivos de aprendizaje

- Entender qué viene después de obtener acceso
- Conocer las fases de la post-explotación
- Introducir el concepto de OPSEC
- Situar la post-explotación en el pentest

---

## 📚 Ya estás dentro, ¿y ahora qué?

Hasta aquí (semanas 13-19) lograste **acceso** y lo **escalaste**. La **post-explotación** es todo lo que haces **después**: convertir un punto de apoyo en un objetivo cumplido. En un pentest, demuestra el **impacto real** de un compromiso.

```
Acceso → Escalada → POST-EXPLOTACIÓN → Reporte
```

---

## 🧭 Las fases

| Fase | Qué hace | Semana |
| --- | --- | --- |
| **Recolección** | Qué hay en la máquina: datos, credenciales, configs | esta |
| **Persistencia** | Mantener el acceso aunque reinicien | teoría 02 |
| **Pivoting** | Usar este equipo para alcanzar otros | teoría 03 |
| **Exfiltración** | Sacar los datos (demostrativamente) | teoría 04 |
| **Limpieza** | Quitar lo que dejaste | teoría 04 |

No todas se usan siempre: dependen del objetivo del pentest y de las **reglas de compromiso**.

---

## 🔍 Recolección: qué buscar

Una vez dentro, inventaría lo valioso:

```bash
# Linux
cat ~/.bash_history
find / -name "*.conf" 2>/dev/null
ls -la ~/.ssh/
# Windows
dir C:\Users\*\Documents
cmdkey /list
```

| Objetivo | Por qué |
| --- | --- |
| Credenciales | Movimiento lateral (semana 19) |
| Datos sensibles | Demostrar impacto (lo que protege el cliente) |
| Configuraciones | Más vectores, arquitectura |
| Información de red | Pivoting (teoría 03) |

---

## 🤫 OPSEC: operar con discreción

**OPSEC** (seguridad de las operaciones) es no delatarte. Cada acción deja rastro (semana 19). En un pentest realista, operar con sigilo prueba si el **equipo de defensa** (blue team) te detecta:

- Herramientas y comandos **ruidosos** disparan alertas.
- Subir binarios conocidos (mimikatz) los detecta el EDR.
- Enumeración masiva se ve en los logs.

> ⚠️ El objetivo de un pentest no es «ser invisible» por deporte, sino **evaluar la detección**. Lo que hagas se **acuerda** con el cliente: a veces se opera ruidoso a propósito para probar el SOC.

---

## ✅ Comprueba que entendiste

1. ¿Qué es la post-explotación y por qué demuestra el impacto real?
2. ¿Cuáles son las cinco fases?
3. ¿Qué es OPSEC y por qué importa en un pentest?

[← Volver a la semana](../README.md) · [Siguiente: Persistencia →](02-persistencia.md)