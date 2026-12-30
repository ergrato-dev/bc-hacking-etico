# 🎯 Proyecto: Escalada de privilegios en Windows

<!-- uso-ia:inicio -->
> [!IMPORTANT]
> **Declara el uso de IA.** Tu entrega incluye un archivo `USO-IA.md`, también si no usaste IA. Sin él
> no se evalúa. Copia la [plantilla](../../../docs/plantillas/USO-IA.md) y lee la [política de uso de IA](../../../docs/uso-de-ia.md).
<!-- uso-ia:fin -->

## 📋 Descripción

Escalarás de un usuario limitado a **SYSTEM** (o Administrador) en un objetivo Windows de laboratorio autorizado y entregarás un **informe** con la ruta de escalada y su remediación.

> ⚖️ **Objetivo autorizado, obligatorio.** Usa **uno**:
> - Una sala de **Windows PrivEsc** de **TryHackMe**/**HackTheBox**.
> - Una VM Windows **propia** preparada para el ejercicio.
> - El objetivo que te asigne el instructor.
>
> Escalar en un sistema ajeno sin autorización escrita es delito grave (Ley 1273 de 2009).

---

## 🏢 Escenario

Tienes acceso como usuario limitado en un Windows corporativo. El cliente quiere saber si un atacante llegaría a **SYSTEM** y qué configuración lo permite.

---

## 📝 Entregables

### Incremento 1: escalada (18 pts)

Documento `escalada.md` con:

1. **Punto de partida**: usuario, grupos, `whoami /priv`.
2. **Enumeración**: winPEAS/PowerUp + manual, con vectores candidatos.
3. **Vector explotado**: al menos **uno** (servicio mal configurado, ruta sin comillas, AlwaysInstallElevated, token/potato, credencial guardada), con el comando y **por qué** funciona.
4. **SYSTEM**: evidencia (`whoami` = `nt authority\system` o administrador).
5. (Opcional) volcado de hashes y su uso (semana 15).

### Incremento 2: el informe (12 pts)

Documento `informe-privesc-windows.md` con:

1. **Resumen ejecutivo** (máx. 200 palabras).
2. **Alcance, autorización y metodología**.
3. **Ruta de escalada**: pasos, usuario → SYSTEM.
4. **Hallazgos**: la mala configuración, con **CVSS v4.0**, evidencia y **remediación**.
5. **El fallo clave**: qué cambio habría impedido la escalada.

---

## 🎓 Criterios de evaluación

| Criterio | Puntos | Se verifica |
| --- | --- | --- |
| Enumeración sistemática | 6 | winPEAS/PowerUp + manual, vectores |
| Escalada a SYSTEM/admin | 8 | Evidencia (whoami) |
| Comprensión del vector | 4 | Explica por qué, no copia a ciegas |
| Informe con remediación | 6 | Ejecutivo + técnico, fallo clave |
| Uso correcto de potato/UAC | 2 | Variante adecuada a la versión |
| Rigor ético (objetivo autorizado) | 2 | Objetivo válido |

> En la jornada nocturna hay un solo incremento (30 pts): escalada por un vector con informe.

---

## 📌 Reglas

- Si ves `SeImpersonate`, usa la variante de potato correcta para la versión de Windows.
- Prefiere configuración y tokens antes que exploits de parches faltantes.
- En la sustentación explicarás **por qué** funcionó tu escalada.

[← Ejercicios](../2-ejercicios/04-cadena-system.md) · [Semana](../README.md)