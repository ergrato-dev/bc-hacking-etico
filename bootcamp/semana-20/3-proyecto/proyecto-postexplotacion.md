# 🎯 Proyecto: Evaluación de post-explotación

<!-- uso-ia:inicio -->
> [!IMPORTANT]
> **Declara el uso de IA.** Tu entrega incluye un archivo `USO-IA.md`, también si no usaste IA. Sin él
> no se evalúa. Copia la [plantilla](../../../docs/plantillas/USO-IA.md) y lee la [política de uso de IA](../../../docs/uso-de-ia.md).
<!-- uso-ia:fin -->

## 📋 Descripción

Partiendo de un acceso con privilegios en un objetivo de laboratorio autorizado, ejecutarás una **post-explotación completa** (recolección, persistencia, pivoting, exfiltración demostrativa y limpieza) y entregarás un **informe** del impacto con su remediación.

> ⚖️ **Objetivo autorizado, obligatorio.** Usa **uno**:
> - Una sala de **TryHackMe**/**HackTheBox** (idealmente con pivoting).
> - Una o dos **VMs propias** en una red de laboratorio.
> - El objetivo que te asigne el instructor.
>
> Exfiltra solo **datos de prueba**. Elimina toda persistencia al terminar. Hacer esto en sistemas ajenos sin contrato es delito grave (Ley 1273 de 2009).

---

## 🏢 Escenario

Has comprometido y escalado en un equipo (semanas 13-19). El cliente quiere saber el **impacto real**: ¿qué datos alcanzas?, ¿puedes mantener el acceso?, ¿llegas a otras redes?, ¿sacas información?, ¿lo detectan?

---

## 📝 Entregables

### Incremento 1: la post-explotación (18 pts)

Documento `post-explotacion.md` con, al menos:

1. **Recolección**: información valiosa hallada (credenciales, datos, configs), sin exponer datos reales.
2. **Persistencia**: una técnica instalada, su huella **y su eliminación**.
3. **Pivoting** (si el entorno tiene otra red): túnel y un objetivo alcanzado en la red interna.
4. **Exfiltración**: una muestra de **datos de prueba** sacada por un canal, con lo que vería un defensor.

### Incremento 2: el informe (12 pts)

Documento `informe-postexplotacion.md` con:

1. **Resumen ejecutivo** (máx. 200 palabras): el impacto del compromiso.
2. **Alcance, autorización y metodología**.
3. **Impacto demostrado**: a qué llegaste, con **CVSS v4.0** donde aplique.
4. **Detección**: qué de lo que hiciste era detectable y cómo.
5. **Remediación**: segmentación, EDR, DLP, egress filtering, monitorización.
6. **Inventario de artefactos**: lo que instalaste y **confirmación de limpieza**.

---

## 🎓 Criterios de evaluación

| Criterio | Puntos | Se verifica |
| --- | --- | --- |
| Recolección con impacto | 4 | Datos valiosos identificados |
| Persistencia instalada y eliminada | 5 | Técnica + huella + limpieza |
| Pivoting o alcance ampliado | 4 | Túnel y objetivo interno (o justificación) |
| Exfiltración demostrativa | 3 | Muestra de prueba + detección |
| Informe con remediación | 6 | Impacto + defensas |
| Rigor ético (limpieza, datos de prueba) | 3 | Sin persistencia viva, sin datos reales |

> En la jornada nocturna hay un solo incremento (30 pts): recolección + persistencia (instalada y eliminada) + exfiltración de muestra, con informe.

---

## 📌 Reglas

- **Elimina** toda persistencia; una olvidada baja la nota y es una brecha real.
- **No** borres logs del sistema; limpia solo tus artefactos.
- Exfiltra solo datos de prueba. Severidad con **CVSS v4.0**.

[← Ejercicios](../2-ejercicios/04-cadena-limpieza.md) · [Semana](../README.md)