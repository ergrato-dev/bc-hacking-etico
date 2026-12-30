# 🎯 Proyecto: Mapa de servicios de un objetivo

<!-- uso-ia:inicio -->
> [!IMPORTANT]
> **Declara el uso de IA.** Tu entrega incluye un archivo `USO-IA.md`, también si no usaste IA. Sin él
> no se evalúa. Copia la [plantilla](../../../docs/plantillas/USO-IA.md) y lee la [política de uso de IA](../../../docs/uso-de-ia.md).
<!-- uso-ia:fin -->

## 📋 Descripción

Escanearás a fondo un objetivo de laboratorio autorizado y entregarás un **mapa de servicios** con versiones y vulnerabilidades potenciales, en formato de informe.

> ⚖️ **Objetivo autorizado, obligatorio.** Usa **uno**:
> - Una VM vulnerable en tu red host-only: **Metasploitable 2/3**, VulnHub, etc.
> - Una sala de **TryHackMe** o **HackTheBox** de escaneo.
> - El objetivo que te asigne el instructor.
> - Para prácticas sueltas: `scanme.nmap.org` (sin martillearlo).
>
> Escanear un tercero sin autorización es acceso abusivo (Ley 1273 de 2009).

---

## 🏢 Escenario

El cliente autorizó la fase de **escaneo**. Necesita un inventario completo de servicios: qué puertos expone, qué software y versión corre cada uno, y qué vulnerabilidades potenciales se derivan, para priorizar las fases de explotación.

---

## 📝 Entregables

### Incremento 1: escaneo (18 pts)

Documento `escaneo.md` con el comando exacto de cada fase y su salida guardada (`-oA`):

1. **Descubrimiento**: host(s) vivo(s).
2. **Puertos**: escaneo TCP completo (`-p-`) y UDP de los más comunes.
3. **Versiones y SO**: `-sV` y `-O` sobre los puertos abiertos.
4. **NSE**: scripts por defecto y, en laboratorio, `--script vuln` sobre los servicios.
5. **Evidencia**: adjunta o referencia los archivos `.nmap`/`.gnmap`.

### Incremento 2: mapa e informe (12 pts)

Documento `mapa-servicios.md` con:

1. **Tabla de servicios**: Puerto · Protocolo · Servicio · Versión · Estado.
2. **Diagrama** del host y sus servicios expuestos.
3. **Vulnerabilidades potenciales**: por cada versión, qué CVE o exploit podría aplicar (con `searchsploit`), marcado como **potencial** hasta verificar.
4. **Priorización**: qué servicio atacarías primero y por qué (facilidad, impacto).
5. **Nota de ruido**: cuánto ruido generó tu escaneo y cómo lo reducirías en un pentest sigiloso (timing, selección de puertos).

---

## 🎓 Criterios de evaluación

| Criterio | Puntos | Se verifica |
| --- | --- | --- |
| Estrategia de escaneo por fases | 8 | Descubrir → rápido → completo → profundo |
| Detección de versiones y SO | 6 | Versiones exactas por puerto |
| Uso de NSE | 4 | Scripts por defecto y vuln |
| Mapa y priorización | 8 | Tabla clara, prioridad justificada |
| Rigor ético y manejo del ruido | 4 | Objetivo autorizado; conciencia de huella |

> En la jornada nocturna hay un solo incremento (30 pts) con los mismos criterios.

---

## 📌 Reglas

- Guarda **toda** la salida cruda (`-oA`): es tu evidencia.
- Las vulnerabilidades son **potenciales** hasta verificarlas (semana 12). No afirmes que algo es explotable sin comprobarlo.
- No exploites todavía: esta semana es **escanear y mapear**.

[← Ejercicios](../2-ejercicios/04-escaneo-completo.md) · [Semana](../README.md)