# 🎯 Tipos de Pruebas de Seguridad

<img src="../0-assets/04-tipos-pruebas.svg" alt="Tipos de Pruebas" width="100%">

---

## 🎯 Objetivos de Aprendizaje

- Diferenciar entre Black, White y Gray Box testing
- Comprender los roles de Red Team, Blue Team y Purple Team
- Conocer otros tipos de evaluaciones de seguridad
- Elegir el tipo de prueba adecuado para cada escenario

---

## 🎨 Por Nivel de Conocimiento: Box Testing

### 🔲 Black Box Testing

**Definición:** El pentester no tiene conocimiento previo del sistema objetivo.

```
Conocimiento del pentester: NINGUNO
├── Sin credenciales
├── Sin documentación
├── Sin código fuente
├── Sin arquitectura
└── Solo nombre de empresa o URL
```

**Ventajas:**

- Simula un atacante externo real
- Descubre lo que un atacante vería
- Sin sesgos por conocimiento previo

**Desventajas:**

- Consume más tiempo
- Puede no encontrar vulnerabilidades internas
- Cobertura limitada

**Ideal para:**

- Evaluar defensa perimetral
- Simular ataques externos
- Validar controles de acceso

**Ejemplo:**

```
Cliente: "Aquí está nuestra URL: https://empresa.com"
Pentester: Comienza desde cero, como un atacante real.
```

---

### ⬜ White Box Testing

**Definición:** El pentester tiene acceso completo a toda la información.

```
Conocimiento del pentester: TOTAL
├── Credenciales de todos los niveles
├── Código fuente
├── Documentación de arquitectura
├── Diagramas de red
├── Configuraciones
└── Acceso a desarrolladores
```

**Ventajas:**

- Cobertura máxima
- Encuentra vulnerabilidades profundas
- Más eficiente en tiempo
- Revisión de código incluida

**Desventajas:**

- No simula atacante externo real
- Puede generar falsos positivos
- Requiere más recursos del cliente

**Ideal para:**

- Auditorías de código
- Evaluaciones de compliance
- Sistemas críticos
- Pre-producción

**Ejemplo:**

```
Cliente proporciona:
├── Acceso VPN
├── Credenciales admin
├── Repositorio Git
├── Documentación técnica
└── Sesiones con equipo de desarrollo
```

---

### 🔳 Gray Box Testing

**Definición:** El pentester tiene conocimiento parcial del sistema.

```
Conocimiento del pentester: PARCIAL
├── Credenciales de usuario normal
├── Documentación básica
├── Algunas configuraciones
└── Conocimiento de tecnologías usadas
```

**Ventajas:**

- Balance entre realismo y eficiencia
- Simula atacante interno o credenciales robadas
- Cobertura razonable

**Desventajas:**

- No completamente realista
- Puede perder algunas vulnerabilidades

**Ideal para:**

- Evaluaciones regulares
- Pruebas de aplicaciones web
- Simular insider threat
- Verificar seguridad post-autenticación

**Ejemplo:**

```
Cliente proporciona:
├── Cuenta de usuario estándar
├── URL de staging
└── Descripción general de la aplicación
```

---

### Comparativa Visual

```
                    Conocimiento
                         │
    ┌────────────────────┼────────────────────┐
    │                    │                    │
 Black Box           Gray Box            White Box
    │                    │                    │
  Nada              Parcial               Todo
    │                    │                    │
 Externo            Interno              Auditor
```

| Aspecto      | Black Box        | Gray Box                     | White Box   |
| ------------ | ---------------- | ---------------------------- | ----------- |
| Conocimiento | Ninguno          | Parcial                      | Total       |
| Tiempo       | Más              | Medio                        | Menos       |
| Cobertura    | Menor            | Media                        | Mayor       |
| Realismo     | Mayor            | Medio                        | Menor       |
| Costo        | Más horas        | Medio                        | Menos horas |
| Simula       | Atacante externo | Insider/Credenciales robadas | Auditor     |

---

## 🔴🔵🟣 Por Rol: Teams

### 🔴 Red Team

**Definición:** Equipo ofensivo que simula adversarios reales.

```
Objetivo: Lograr objetivos específicos como un atacante real

Características:
├── Operaciones encubiertas
├── Sin límites de tiempo estrictos
├── Usa ingeniería social
├── Ataques físicos posibles
├── Simula APT (Advanced Persistent Threat)
└── El Blue Team NO sabe que hay prueba
```

**Actividades típicas:**

- Phishing dirigido (spear phishing)
- Evasión de controles de seguridad
- Movimiento lateral prolongado
- Establecimiento de persistencia
- Exfiltración de datos

**Diferencia con Pentest:**

| Pentest                    | Red Team                   |
| -------------------------- | -------------------------- |
| Encontrar vulnerabilidades | Lograr objetivo específico |
| Scope definido             | Scope amplio               |
| Tiempo limitado            | Operación prolongada       |
| Blue Team sabe             | Blue Team no sabe          |
| Técnico                    | Técnico + Social + Físico  |

---

### 🔵 Blue Team

**Definición:** Equipo defensivo que protege la organización.

```
Objetivo: Detectar, prevenir y responder a amenazas

Responsabilidades:
├── Monitoreo de seguridad (SOC)
├── Gestión de vulnerabilidades
├── Respuesta a incidentes
├── Hardening de sistemas
├── Análisis de logs (SIEM)
└── Threat hunting
```

**Herramientas comunes:**

- SIEM (Splunk, ELK)
- EDR (CrowdStrike, Carbon Black)
- Firewalls, IDS/IPS
- Antivirus/Antimalware
- SOAR

---

### 🟣 Purple Team

**Definición:** Colaboración entre Red Team y Blue Team.

```
Objetivo: Mejorar detección y respuesta mediante colaboración

Modelo:
┌─────────────────────────────────────┐
│           Purple Team               │
│                                     │
│   Red Team ←──→ Blue Team          │
│   (Ataca)   ↕    (Defiende)        │
│            │                        │
│      Retroalimentación              │
│         continua                    │
└─────────────────────────────────────┘
```

**Beneficios:**

- Red Team muestra técnicas a Blue Team
- Blue Team aprende a detectar mejor
- Mejora continua de defensas
- Validación de controles
- Reducción de tiempo de detección

---

## 📋 Otros Tipos de Evaluaciones

### Vulnerability Assessment vs Penetration Testing

| Aspecto            | Vulnerability Assessment     | Penetration Testing       |
| ------------------ | ---------------------------- | ------------------------- |
| Objetivo           | Identificar vulnerabilidades | Explotar vulnerabilidades |
| Profundidad        | Superficial                  | Profundo                  |
| Automatización     | Alta (escáneres)             | Baja (manual)             |
| Explotación        | No                           | Sí                        |
| Impacto demostrado | No                           | Sí                        |
| Frecuencia         | Continua/mensual             | Anual/semestral           |

### Security Audit

```
Características:
├── Evaluación de compliance
├── Basado en estándares (ISO 27001, PCI-DSS)
├── Revisión de políticas y procedimientos
├── Entrevistas con personal
└── Documentación exhaustiva
```

### Bug Bounty

```
Modelo:
├── Programa público o privado
├── Investigadores externos
├── Pagos por vulnerabilidad encontrada
├── Scope definido
└── Plataformas: HackerOne, Bugcrowd, Intigriti
```

---

## 🎯 Escenarios de Prueba

### Por Objetivo

| Tipo                   | Objetivo               | Ejemplo                        |
| ---------------------- | ---------------------- | ------------------------------ |
| **Network Pentest**    | Infraestructura de red | Servidores, routers, firewalls |
| **Web App Pentest**    | Aplicaciones web       | OWASP Top 10                   |
| **Mobile Pentest**     | Apps móviles           | Android, iOS                   |
| **API Pentest**        | APIs REST/GraphQL      | Autenticación, autorización    |
| **Cloud Pentest**      | Infraestructura cloud  | AWS, Azure, GCP                |
| **IoT Pentest**        | Dispositivos IoT       | Firmware, protocolos           |
| **Social Engineering** | Factor humano          | Phishing, vishing              |
| **Physical Pentest**   | Seguridad física       | Acceso a instalaciones         |
| **Wireless Pentest**   | Redes inalámbricas     | WiFi, Bluetooth                |

---

## 📊 Matriz de Decisión

```
¿Qué tipo de prueba necesito?
│
├── ¿Quiero simular atacante externo?
│   └── Sí → Black Box
│
├── ¿Tengo tiempo limitado y necesito cobertura máxima?
│   └── Sí → White Box
│
├── ¿Quiero evaluar defensa interna?
│   └── Sí → Gray Box
│
├── ¿Quiero probar todo el programa de seguridad?
│   └── Sí → Red Team
│
├── ¿Solo necesito lista de vulnerabilidades?
│   └── Sí → Vulnerability Assessment
│
└── ¿Necesito cumplir con regulación?
    └── Sí → Security Audit
```

---

## 🎓 Resumen

| Tipo            | Conocimiento    | Simula           | Mejor para        |
| --------------- | --------------- | ---------------- | ----------------- |
| **Black Box**   | Ninguno         | Atacante externo | Perimetral        |
| **Gray Box**    | Parcial         | Insider          | Apps web          |
| **White Box**   | Total           | Auditor          | Código, críticos  |
| **Red Team**    | Variable        | APT              | Programa completo |
| **Blue Team**   | Total (defensa) | SOC              | Detección         |
| **Purple Team** | Colaborativo    | Mejora continua  | Madurez           |

---

<p align="center">
  <a href="03-frameworks-seguridad.md">← Frameworks</a> |
  <a href="../2-ejercicios/01-identificar-vulnerabilidades.md">Ejercicios →</a>
</p>
