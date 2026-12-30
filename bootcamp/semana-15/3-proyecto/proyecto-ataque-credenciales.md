# 🎯 Proyecto: Evaluación de ataques a credenciales

<!-- uso-ia:inicio -->
> [!IMPORTANT]
> **Declara el uso de IA.** Tu entrega incluye un archivo `USO-IA.md`, también si no usaste IA. Sin él
> no se evalúa. Copia la [plantilla](../../../docs/plantillas/USO-IA.md) y lee la [política de uso de IA](../../../docs/uso-de-ia.md).
<!-- uso-ia:fin -->

## 📋 Descripción

Evaluarás la **resistencia de las credenciales** de un objetivo de laboratorio autorizado (cracking, ataques online y reutilización) y entregarás un **informe** con hallazgos y recomendaciones.

> ⚖️ **Objetivo y hashes autorizados, obligatorio.** Usa **uno**:
> - Hashes y servicios de tus VMs de laboratorio (Metasploitable, VMs Windows propias).
> - Una sala de **TryHackMe**/**HackTheBox** de credenciales.
> - El objetivo que te asigne el instructor.
>
> Crackear hashes o atacar logins de terceros sin autorización escrita es delito (Ley 1273 de 2009).

---

## 🏢 Escenario

El cliente quiere saber si sus contraseñas resisten un ataque real: ¿se crackean rápido?, ¿hay cuentas con contraseñas comunes?, ¿se pueden reutilizar hashes? Tu informe guiará su política de contraseñas y autenticación.

---

## 📝 Entregables

### Incremento 1: ataque (18 pts)

Documento `ataque-credenciales.md` con, al menos, **tres** de estas técnicas y su evidencia:

1. **Cracking offline**: hashes obtenidos, identificación, John/hashcat con wordlist y reglas; cuáles cayeron y en cuánto tiempo.
2. **Ataque online**: fuerza bruta o spraying contra un servicio, con el ruido generado.
3. **Wordlist dirigida**: cewl/crunch + reglas, y por qué mejora a rockyou.
4. **Reutilización**: pass-the-hash o un hash capturado con Responder (si el entorno lo permite).

### Incremento 2: el informe (12 pts)

Documento `informe-credenciales.md` con:

1. **Resumen ejecutivo** (máx. 200 palabras): qué tan fuertes son las credenciales y el riesgo.
2. **Alcance, autorización y metodología**.
3. **Hallazgos**: contraseñas débiles encontradas (anonimizadas o parciales), hashes reutilizables, con **CVSS v4.0** y **remediación**.
4. **Recomendaciones**: política de contraseñas, MFA, hashing moderno (bcrypt/Argon2), defensas contra spraying y relay.

---

## 🎓 Criterios de evaluación

| Criterio | Puntos | Se verifica |
| --- | --- | --- |
| Cracking offline con estrategia | 6 | Identificación + wordlist/reglas/máscara |
| Ataque online o spraying | 4 | Técnica y conciencia del ruido |
| Wordlist dirigida | 4 | cewl/crunch + reglas justificadas |
| Reutilización (PtH/Responder) | 4 | Si el entorno lo permite |
| Informe con remediación | 6 | Política de contraseñas + MFA + hashing |
| Rigor ético (objetivo autorizado) | 2 | Objetivo válido |

> En la jornada nocturna hay un solo incremento (30 pts): cracking offline + un ataque online, con informe.

---

## 📌 Reglas

- No publiques contraseñas reales de terceros; anonimiza o muestra parcial.
- El spraying puede bloquear cuentas: controla el ritmo (reglas de compromiso).
- Severidad con la calculadora **CVSS v4.0** oficial.

[← Ejercicios](../2-ejercicios/04-robo-reutilizacion.md) · [Semana](../README.md)