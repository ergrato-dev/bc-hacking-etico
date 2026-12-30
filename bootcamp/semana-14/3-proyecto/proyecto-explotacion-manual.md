# 🎯 Proyecto: Explotación manual (sin framework)

<!-- uso-ia:inicio -->
> [!IMPORTANT]
> **Declara el uso de IA.** Tu entrega incluye un archivo `USO-IA.md`, también si no usaste IA. Sin él
> no se evalúa. Copia la [plantilla](../../../docs/plantillas/USO-IA.md) y lee la [política de uso de IA](../../../docs/uso-de-ia.md).
<!-- uso-ia:fin -->

## 📋 Descripción

Comprometerás un objetivo de laboratorio autorizado **sin usar Metasploit**, demostrando que entiendes la explotación a fondo, y entregarás un **informe de la cadena de ataque**.

> ⚖️ **Objetivo autorizado, obligatorio.** Usa **uno**:
> - Una VM de **VulnHub** (dificultad fácil/media) en tu red host-only.
> - Una sala de **TryHackMe**/**HackTheBox** sin Metasploit.
> - **Metasploitable 2** explotado a mano.
> - El objetivo que te asigne el instructor.
>
> Explotar un sistema ajeno sin autorización escrita es delito grave (Ley 1273 de 2009).

---

## 🏢 Escenario

El cliente quiere una prueba de explotación **realista y entendida**, no solo «lancé un módulo». Debes conseguir acceso con técnicas manuales, explicar cada paso y recomendar correcciones.

---

## 📝 Entregables

### Incremento 1: explotación manual (18 pts)

Documento `explotacion-manual.md` con:

1. **Reconocimiento y enumeración** del objetivo (sin Metasploit).
2. **Punto de entrada**: la vulnerabilidad explotada y **por qué** funciona.
3. **Exploit o técnica manual**: shell con netcat, exploit adaptado de Exploit-DB (con tus cambios), o cadena web→RCE. Sin módulos de Metasploit.
4. **Shell estabilizada** a TTY.
5. **Evidencia** de cada paso (comandos y salida).

### Incremento 2: el informe (12 pts)

Documento `informe-manual.md` con:

1. **Resumen ejecutivo** (máx. 200 palabras).
2. **Alcance, autorización y metodología**.
3. **Cadena de ataque**: diagrama o pasos, reconocimiento → entrada → shell.
4. **Hallazgos**: cada vulnerabilidad con **CVSS v4.0**, evidencia y **remediación**.
5. **El fallo clave**: qué corrección habría cortado la cadena.

---

## 🎓 Criterios de evaluación

| Criterio | Puntos | Se verifica |
| --- | --- | --- |
| Reconocimiento y enumeración propios | 4 | Sin depender de Metasploit |
| Explotación manual exitosa | 8 | Shell obtenida a mano |
| Comprensión (explica por qué funciona) | 4 | No copiar y pegar a ciegas |
| Shell estabilizada | 2 | TTY interactiva |
| Informe con cadena, CVSS y remediación | 6 | Ejecutivo + técnico |
| Rigor ético (objetivo autorizado) | 2 | Objetivo válido |

> En la jornada nocturna hay un solo incremento (30 pts): un compromiso manual con su cadena e informe.

---

## 📌 Reglas

- **Sin Metasploit** para la explotación (sí puedes usar nmap, ffuf, netcat, exploits públicos adaptados).
- Lee todo exploit **antes** de ejecutarlo; trabaja en una VM aislada.
- Demuestra el acceso sin destruir datos; en la sustentación explicarás cada paso.

[← Ejercicios](../2-ejercicios/04-encadenar.md) · [Semana](../README.md)