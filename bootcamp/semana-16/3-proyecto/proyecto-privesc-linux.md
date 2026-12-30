# 🎯 Proyecto: Escalada de privilegios en Linux

<!-- uso-ia:inicio -->
> [!IMPORTANT]
> **Declara el uso de IA.** Tu entrega incluye un archivo `USO-IA.md`, también si no usaste IA. Sin él
> no se evalúa. Copia la [plantilla](../../../docs/plantillas/USO-IA.md) y lee la [política de uso de IA](../../../docs/uso-de-ia.md).
<!-- uso-ia:fin -->

## 📋 Descripción

Escalarás de un usuario sin privilegios a **root** en un objetivo Linux de laboratorio autorizado y entregarás un **informe** de la ruta de escalada con su remediación.

> ⚖️ **Objetivo autorizado, obligatorio.** Usa **uno**:
> - Una sala de **Linux PrivEsc** de **TryHackMe**/**HackTheBox**.
> - Una VM de **VulnHub** o **Metasploitable 2**.
> - El objetivo que te asigne el instructor.
>
> Escalar privilegios en un sistema ajeno sin autorización escrita es delito grave (Ley 1273 de 2009).

---

## 🏢 Escenario

Has obtenido acceso inicial como usuario sin privilegios (semanas 13-14). El cliente quiere saber si, desde ahí, un atacante puede llegar a **root**, y qué configuración lo permite.

---

## 📝 Entregables

### Incremento 1: escalada (18 pts)

Documento `escalada.md` con:

1. **Punto de partida**: usuario inicial y cómo llegaste.
2. **Enumeración**: manual + linpeas/pspy, con los vectores candidatos.
3. **Vector explotado**: al menos **uno** de configuración (sudo, SUID, cron, PATH, capabilities, archivo escribible), con el comando y **por qué** funciona.
4. **Root**: evidencia (`id`, `/root/...`).
5. (Opcional) un **segundo** vector o un exploit de kernel, explicando su riesgo.

### Incremento 2: el informe (12 pts)

Documento `informe-privesc.md` con:

1. **Resumen ejecutivo** (máx. 200 palabras).
2. **Alcance, autorización y metodología**.
3. **Ruta de escalada**: diagrama o pasos, usuario → root.
4. **Hallazgos**: la mala configuración explotada, con **CVSS v4.0**, evidencia y **remediación** concreta.
5. **El fallo clave**: qué cambio habría impedido la escalada.

---

## 🎓 Criterios de evaluación

| Criterio | Puntos | Se verifica |
| --- | --- | --- |
| Enumeración sistemática | 6 | Manual + automatizada, vectores listados |
| Escalada a root exitosa | 8 | Evidencia (id = root) |
| Comprensión del vector | 4 | Explica por qué funciona, no copia a ciegas |
| Informe con remediación | 6 | Ejecutivo + técnico, fallo clave |
| Preferencia de config sobre kernel | 2 | Justifica el vector elegido |
| Rigor ético (objetivo autorizado) | 2 | Objetivo válido |

> En la jornada nocturna hay un solo incremento (30 pts): escalada por un vector de configuración con informe.

---

## 📌 Reglas

- Prefiere un vector de **configuración** antes que el **kernel** (menos riesgo).
- Lee cualquier exploit **antes** de ejecutarlo; trabaja en la VM aislada.
- En la sustentación explicarás **por qué** funcionó tu escalada.

[← Ejercicios](../2-ejercicios/04-kernel-cadena.md) · [Semana](../README.md)