# 🎯 Proyecto: Compromiso con Metasploit

<!-- uso-ia:inicio -->
> [!IMPORTANT]
> **Declara el uso de IA.** Tu entrega incluye un archivo `USO-IA.md`, también si no usaste IA. Sin él
> no se evalúa. Copia la [plantilla](../../../docs/plantillas/USO-IA.md) y lee la [política de uso de IA](../../../docs/uso-de-ia.md).
<!-- uso-ia:fin -->

## 📋 Descripción

Comprometerás un objetivo de laboratorio autorizado usando **Metasploit** de principio a fin y entregarás un **informe de la cadena de explotación**.

> ⚖️ **Objetivo autorizado, obligatorio.** Usa **uno**:
> - **Metasploitable 2/3** en tu red host-only.
> - Una sala de **TryHackMe**/**HackTheBox** de Metasploit.
> - El objetivo que te asigne el instructor.
>
> Explotar un sistema ajeno sin autorización escrita es delito grave (Ley 1273 de 2009).

---

## 🏢 Escenario

Tras el análisis de vulnerabilidades (semana 12), el cliente autoriza la **fase de explotación controlada**. Debes demostrar el impacto real: obtener acceso, documentar la cadena y recomendar la corrección.

---

## 📝 Entregables

### Incremento 1: explotación (18 pts)

Documento `explotacion.md` con la cadena completa:

1. **Reconocimiento con Metasploit**: `db_nmap`, hosts y servicios.
2. **Selección del exploit**: módulo, por qué, opciones y payload.
3. **Compromiso**: al menos **dos** servicios distintos explotados, con la sesión obtenida y los privilegios (`id`/`getuid`).
4. **Post-explotación básica**: un módulo post o comandos de Meterpreter (información recogida, hashes).
5. **Evidencia**: salida de cada paso.

### Incremento 2: el informe (12 pts)

Documento `informe-explotacion.md` con:

1. **Resumen ejecutivo** (máx. 200 palabras): qué se comprometió y el impacto para el negocio.
2. **Alcance, autorización y metodología**.
3. **Cadena de ataque**: diagrama o pasos de reconocimiento → explotación → post.
4. **Hallazgos**: cada vulnerabilidad explotada con **CVSS v4.0**, evidencia y **remediación**.
5. **Recomendaciones** priorizadas.

---

## 🎓 Criterios de evaluación

| Criterio | Puntos | Se verifica |
| --- | --- | --- |
| Reconocimiento integrado (db_nmap) | 4 | Hosts/servicios en la DB |
| Dos+ servicios explotados con sesión | 8 | Acceso demostrado (id/getuid) |
| Post-explotación | 4 | Módulo post o Meterpreter |
| Cadena de ataque documentada | 6 | Reproducible y clara |
| Informe con CVSS y remediación | 6 | Ejecutivo + técnico |
| Rigor ético (objetivo autorizado) | 2 | Objetivo válido |

> En la jornada nocturna hay un solo incremento (30 pts): un servicio explotado con su cadena e informe.

---

## 📌 Reglas

- Algunos exploits pueden **tumbar** el servicio: trabaja en laboratorio, no en producción.
- Demuestra el acceso; no destruyas ni exfiltres datos reales.
- Entiende cada módulo que uses: en la sustentación explicarás **por qué** funcionó.

[← Ejercicios](../2-ejercicios/04-auxiliares.md) · [Semana](../README.md)