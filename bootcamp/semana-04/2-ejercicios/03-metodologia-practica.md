# 📋 Ejercicio: Aplicar Metodología PTES

## 🎯 Objetivo

Aplicar las 7 fases de PTES en un escenario simulado de pentesting.

---

## 📋 Escenario

**Cliente:** TechCorp Solutions S.A.  
**Tipo:** Empresa de desarrollo de software  
**Empleados:** 150  
**Infraestructura:**

- Sitio web corporativo: www.techcorp-solutions.com
- Aplicación web de clientes: portal.techcorp-solutions.com
- 3 servidores en la nube (AWS)
- Red interna con 50 estaciones de trabajo
- VPN para empleados remotos

**Solicitud:** Realizar un pentest de su aplicación web y perímetro externo.

---

## 🏋️ Fase 1: Pre-engagement Interactions

### Tarea 1.1: Definir el Scope

Completa la siguiente plantilla:

```markdown
## Scope del Proyecto

### Activos en Scope

- [ ] www.techcorp-solutions.com
- [ ] portal.techcorp-solutions.com
- [ ]
- [ ]

### Activos FUERA de Scope

- [ ]
- [ ]
- [ ]

### Tipos de pruebas autorizadas

- [ ] Escaneo de puertos
- [ ] Escaneo de vulnerabilidades
- [ ] Explotación controlada
- [ ] Ingeniería social: Sí / No
- [ ] Ataques físicos: Sí / No
- [ ] DoS/DDoS: Sí / No

### Restricciones de horario

- Horario permitido:
- Días permitidos:
- Blackout periods:
```

### Tarea 1.2: Rules of Engagement

Define las reglas de compromiso:

```markdown
## Rules of Engagement (RoE)

### Comunicación de emergencia

- Contacto técnico:
- Teléfono 24/7:
- Palabra clave para detener:

### Acciones prohibidas

1.
2.
3.

### Manejo de datos sensibles

- Si se encuentran datos de clientes:
- Almacenamiento de evidencias:
- Destrucción post-proyecto:

### Escalamiento

- Vulnerabilidad crítica encontrada:
- Sistema caído accidentalmente:
```

### Tarea 1.3: Documento de Autorización

Redacta los puntos clave que debe incluir:

```markdown
## Autorización de Pruebas de Seguridad

### Información del cliente

- Empresa:
- Representante legal:
- Cargo:

### Información del pentester

- Empresa/Consultor:
- Responsable:

### Alcance autorizado

[Resumen del scope]

### Período de pruebas

- Inicio:
- Fin:

### Firmas

- Cliente: ********\_******** Fecha: **\_\_\_**
- Pentester: ******\_\_\_****** Fecha: **\_\_\_**
```

---

## 🏋️ Fase 2: Intelligence Gathering

### Tarea 2.1: Reconocimiento Pasivo

Lista las técnicas de OSINT que usarías:

```markdown
## Plan de Reconocimiento Pasivo

### DNS y Dominios

- [ ] Herramienta:
- [ ] Información a obtener:

### Empleados y emails

- [ ] Fuentes: LinkedIn,
- [ ] Herramienta:

### Tecnologías

- [ ] Wappalyzer
- [ ] BuiltWith
- [ ]

### Subdominios

- [ ] Herramienta:
- [ ] Técnica:

### Histórico

- [ ] Wayback Machine
- [ ]
```

### Tarea 2.2: Reconocimiento Activo (simulado)

Documenta qué comandos ejecutarías:

```bash
# DNS Enumeration
# Comando:

# Port Scanning
# Comando:

# Web Technology Fingerprinting
# Comando:

# Directory Enumeration
# Comando:
```

---

## 🏋️ Fase 3: Threat Modeling

### Tarea 3.1: Identificar Activos

```markdown
## Activos Críticos

| Activo                        | Tipo    | Criticidad | Datos que contiene |
| ----------------------------- | ------- | ---------- | ------------------ |
| portal.techcorp-solutions.com | Web App | Alta       | Datos clientes     |
|                               |         |            |                    |
|                               |         |            |                    |
```

### Tarea 3.2: Vectores de Ataque

```markdown
## Vectores de Ataque Potenciales

| Vector         | Probabilidad | Impacto | Prioridad |
| -------------- | ------------ | ------- | --------- |
| SQLi en portal |              |         |           |
|                |              |         |           |
|                |              |         |           |
```

---

## 🏋️ Fase 4: Vulnerability Analysis

### Tarea 4.1: Plan de Escaneo

```markdown
## Plan de Análisis de Vulnerabilidades

### Herramientas a utilizar

| Herramienta | Propósito           | Configuración |
| ----------- | ------------------- | ------------- |
| Nmap        | Puertos y servicios | -sV -sC       |
|             |                     |               |
|             |                     |               |

### Orden de ejecución

1.
2.
3.
```

### Tarea 4.2: Hallazgos Simulados

Imagina que encontraste estas vulnerabilidades. Clasifícalas:

```markdown
## Vulnerabilidades Identificadas

| ID    | Vulnerabilidad  | CVSS | Evidencia |
| ----- | --------------- | ---- | --------- |
| V-001 | SQLi en login   |      |           |
| V-002 | XSS en búsqueda |      |           |
| V-003 | SSL/TLS débil   |      |           |
| V-004 |                 |      |           |
```

---

## 🏋️ Fase 5: Exploitation

### Tarea 5.1: Plan de Explotación

Para cada vulnerabilidad, define:

```markdown
## Plan de Explotación

### V-001: SQL Injection en Login

**Objetivo:** Demostrar acceso no autorizado a datos

**Herramientas:**

-

**Pasos:**

1.
2.
3.

**Evidencia a capturar:**

-

**Riesgos de la explotación:**

-

**Plan de rollback:**

-
```

---

## 🏋️ Fase 6: Post-Exploitation

### Tarea 6.1: Actividades Post-Explotación

Si lograste acceso, ¿qué harías?

```markdown
## Actividades Post-Explotación (Simuladas)

### Escalada de privilegios

- Técnica a intentar:
- Objetivo:

### Movimiento lateral

- Sistemas a intentar acceder:
- Credenciales a buscar:

### Persistencia (solo documentar, no implementar)

- Técnica que usaría un atacante real:

### Datos a demostrar acceso (sin exfiltrar)

- Tipo de datos:
- Muestra segura:
```

---

## 🏋️ Fase 7: Reporting

### Tarea 7.1: Estructura del Reporte

```markdown
## Estructura del Informe Final

1. Executive Summary (1 página)

   -

2. Metodología

   -

3. Alcance y limitaciones

   -

4. Resumen de hallazgos

   -

5. Hallazgos detallados

   -

6. Recomendaciones priorizadas

   -

7. Anexos
   -
```

---

## ✅ Entregables

1. [ ] Scope y RoE documentados
2. [ ] Plan de reconocimiento
3. [ ] Threat model con activos y vectores
4. [ ] Plan de análisis de vulnerabilidades
5. [ ] Plan de explotación (simulado)
6. [ ] Estructura de reporte

---

## 📊 Rúbrica de Evaluación

| Criterio                     | Puntos  |
| ---------------------------- | ------- |
| Pre-engagement completo      | 20      |
| Plan de reconocimiento       | 15      |
| Threat modeling              | 15      |
| Análisis de vulnerabilidades | 15      |
| Plan de explotación          | 15      |
| Estructura de reporte        | 20      |
| **Total**                    | **100** |

---

<p align="center">
  <a href="02-mapeo-mitre.md">← Ejercicio Anterior</a> |
  <a href="04-documentacion-pentest.md">Siguiente Ejercicio →</a>
</p>
