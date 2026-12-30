# 🎯 Proyecto: Auditoría de contenedores y nube

<!-- uso-ia:inicio -->
> [!IMPORTANT]
> **Declara el uso de IA.** Tu entrega incluye un archivo `USO-IA.md`, también si no usaste IA. Sin él
> no se evalúa. Copia la [plantilla](../../../docs/plantillas/USO-IA.md) y lee la [política de uso de IA](../../../docs/uso-de-ia.md).
<!-- uso-ia:fin -->

## 📋 Descripción

Auditarás la seguridad de un entorno de **contenedores** y/o **nube** de laboratorio autorizado (configuración, escape, imágenes, IAM) y entregarás un **informe** con hallazgos y remediación.

> ⚖️ **Entorno autorizado, obligatorio.** Usa **uno**:
> - Tu propio **Docker** en Kali (montando tú las configuraciones a auditar).
> - Una sala **cloud/contenedores** de **TryHackMe**/**HackTheBox**.
> - Tu **cuenta de nube** de laboratorio (nivel gratuito) o la que asigne el instructor.
>
> Auditar infraestructura ajena sin contrato es delito grave (Ley 1273 de 2009).

---

## 🏢 Escenario

El cliente despliega sus aplicaciones en contenedores y en la nube. Quiere saber si su configuración resiste: ¿se escapa de un contenedor?, ¿hay imágenes vulnerables o con secretos?, ¿hay buckets públicos o IAM excesivo?

---

## 📝 Entregables

### Incremento 1: la auditoría (18 pts)

Documento `auditoria-contenedores-nube.md` con al menos **tres** de:

1. **Enumeración de contenedor**: detección, superficie, config peligrosa.
2. **Escape**: desde un contenedor mal configurado (que tú montas) al host, explicando por qué.
3. **Escaneo de imágenes**: Trivy/Grype, vulnerabilidades y secretos encontrados.
4. **Nube**: un error de configuración (bucket público, IAM excesivo, metadatos/SSRF), real en laboratorio o bien explicado.

### Incremento 2: el informe (12 pts)

Documento `informe-contenedores-nube.md` con:

1. **Resumen ejecutivo** (máx. 200 palabras).
2. **Alcance, autorización y metodología**.
3. **Hallazgos**: cada uno con **CVSS v4.0**, evidencia y **remediación**.
4. **Recomendaciones**: contenedores sin root, no exponer el socket, imágenes mínimas/fijadas/escaneadas, IAM de mínimo privilegio, IMDSv2.

---

## 🎓 Criterios de evaluación

| Criterio | Puntos | Se verifica |
| --- | --- | --- |
| Enumeración de contenedor | 4 | Detección + superficie |
| Escape explicado | 5 | Vía socket/privileged/caps, con el porqué |
| Escaneo de imágenes | 4 | Vulnerabilidades + secretos |
| Hallazgo de nube | 3 | Config débil real o bien explicada |
| Informe con remediación | 6 | Defensas concretas por hallazgo |
| Rigor ético (entorno propio) | 2 | Autorizado |

> En la jornada nocturna hay un solo incremento (30 pts): un escape de contenedor + un escaneo de imagen con informe.

---

## 📌 Reglas

- Monta tú las malas configuraciones para practicar; no las busques en infraestructura ajena.
- **Nunca `:latest`** en las imágenes que uses; versión fijada con 7+ días.
- Severidad con **CVSS v4.0**.

[← Ejercicios](../2-ejercicios/04-imagenes.md) · [Semana](../README.md)