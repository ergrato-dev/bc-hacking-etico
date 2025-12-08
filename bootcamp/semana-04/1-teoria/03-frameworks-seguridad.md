# 🏗️ Frameworks de Seguridad

<img src="../0-assets/03-mitre-attack.svg" alt="MITRE ATT&CK Framework" width="100%">

---

## 🎯 Objetivos de Aprendizaje

- Comprender MITRE ATT&CK y su uso en pentesting
- Conocer el sistema CVE/CVSS para vulnerabilidades
- Entender CWE para clasificar debilidades
- Aplicar frameworks en evaluaciones reales

---

## 🔴 MITRE ATT&CK

### ¿Qué es MITRE ATT&CK?

**ATT&CK** = Adversarial Tactics, Techniques, and Common Knowledge

Es una base de conocimiento de tácticas y técnicas de adversarios basada en observaciones del mundo real. Documenta **cómo** los atacantes operan.

### Estructura de ATT&CK

```
MITRE ATT&CK
│
├── Tácticas (14)     → El "POR QUÉ" del ataque
│   └── Técnicas      → El "CÓMO" se logra
│       └── Sub-técnicas → Variaciones específicas
│
├── Matrices
│   ├── Enterprise (Windows, Linux, macOS, Cloud)
│   ├── Mobile (Android, iOS)
│   └── ICS (Industrial Control Systems)
│
└── Grupos/Software   → Actores y herramientas conocidas
```

### Las 14 Tácticas (Enterprise)

| #   | Táctica                  | Objetivo                  | Ejemplo de Técnica           |
| --- | ------------------------ | ------------------------- | ---------------------------- |
| 1   | **Reconnaissance**       | Recopilar información     | Active Scanning              |
| 2   | **Resource Development** | Preparar infraestructura  | Acquire Infrastructure       |
| 3   | **Initial Access**       | Entrar al sistema         | Phishing, Exploit Public App |
| 4   | **Execution**            | Ejecutar código malicioso | PowerShell, Python           |
| 5   | **Persistence**          | Mantener acceso           | Scheduled Tasks, Registry    |
| 6   | **Privilege Escalation** | Obtener más permisos      | SUID, Token Manipulation     |
| 7   | **Defense Evasion**      | Evitar detección          | Obfuscation, Clear Logs      |
| 8   | **Credential Access**    | Robar credenciales        | Keylogging, Dumping          |
| 9   | **Discovery**            | Explorar el entorno       | Network Scanning             |
| 10  | **Lateral Movement**     | Moverse en la red         | SSH, RDP, SMB                |
| 11  | **Collection**           | Recopilar datos           | Screen Capture, Clipboard    |
| 12  | **Command & Control**    | Comunicación con atacante | HTTP, DNS tunneling          |
| 13  | **Exfiltration**         | Extraer datos             | Cloud Storage, USB           |
| 14  | **Impact**               | Causar daño               | Ransomware, Wiper            |

### Ejemplo: Técnica T1059 (Command and Scripting Interpreter)

```
T1059 - Command and Scripting Interpreter
│
├── T1059.001 - PowerShell
├── T1059.002 - AppleScript
├── T1059.003 - Windows Command Shell (cmd)
├── T1059.004 - Unix Shell (bash, sh)
├── T1059.005 - Visual Basic
├── T1059.006 - Python
├── T1059.007 - JavaScript
└── T1059.008 - Network Device CLI
```

### Uso en Pentesting

```bash
# Mapear un ataque a MITRE ATT&CK

Acción realizada: Usar nmap para escanear la red
Táctica: Discovery
Técnica: T1046 - Network Service Discovery

Acción realizada: Explotar EternalBlue
Táctica: Initial Access / Lateral Movement
Técnica: T1210 - Exploitation of Remote Services

Acción realizada: Crear usuario administrador
Táctica: Persistence
Técnica: T1136.001 - Create Account: Local Account
```

### ATT&CK Navigator

Herramienta visual para mapear técnicas:

- URL: https://mitre-attack.github.io/attack-navigator/
- Permite crear "layers" personalizados
- Útil para documentar en reportes

---

## 🔢 CVE - Common Vulnerabilities and Exposures

### ¿Qué es CVE?

Sistema de identificación única para vulnerabilidades de seguridad conocidas públicamente.

### Formato

```
CVE-YYYY-NNNNN

Donde:
- CVE: Prefijo fijo
- YYYY: Año de asignación
- NNNNN: Número secuencial (4-7 dígitos)
```

### Ejemplos Famosos

| CVE            | Nombre         | Descripción           | CVSS |
| -------------- | -------------- | --------------------- | ---- |
| CVE-2021-44228 | Log4Shell      | RCE en Log4j          | 10.0 |
| CVE-2017-0144  | EternalBlue    | SMBv1 RCE (WannaCry)  | 8.1  |
| CVE-2014-0160  | Heartbleed     | OpenSSL memory leak   | 7.5  |
| CVE-2014-6271  | Shellshock     | Bash RCE              | 9.8  |
| CVE-2021-34527 | PrintNightmare | Windows Print Spooler | 8.8  |

### Ciclo de Vida de un CVE

```
1. Descubrimiento
   ↓
2. Reporte al vendor (Responsible Disclosure)
   ↓
3. Asignación de CVE ID por CNA
   ↓
4. Desarrollo de parche
   ↓
5. Publicación coordinada
   ↓
6. Explotación activa (si no se parchea)
```

### Buscar CVEs

```bash
# Recursos
- https://cve.mitre.org/
- https://nvd.nist.gov/
- https://www.cvedetails.com/
- https://vulners.com/

# Buscar CVEs para un producto
searchsploit apache 2.4
```

---

## 📊 CVSS - Common Vulnerability Scoring System

### ¿Qué es CVSS?

Sistema estandarizado para calificar la severidad de vulnerabilidades en una escala de 0.0 a 10.0.

### Versiones

| Versión  | Estado | Uso                      |
| -------- | ------ | ------------------------ |
| CVSS 2.0 | Legacy | Aún en algunos sistemas  |
| CVSS 3.0 | Común  | Ampliamente adoptado     |
| CVSS 3.1 | Actual | Estándar actual          |
| CVSS 4.0 | Nuevo  | Adoptándose gradualmente |

### Grupos de Métricas (CVSS 3.1)

```
CVSS Score
│
├── Base Score (Obligatorio)
│   ├── Exploitability Metrics
│   │   ├── Attack Vector (AV)
│   │   ├── Attack Complexity (AC)
│   │   ├── Privileges Required (PR)
│   │   ├── User Interaction (UI)
│   │   └── Scope (S)
│   │
│   └── Impact Metrics
│       ├── Confidentiality (C)
│       ├── Integrity (I)
│       └── Availability (A)
│
├── Temporal Score (Opcional)
│   ├── Exploit Code Maturity (E)
│   ├── Remediation Level (RL)
│   └── Report Confidence (RC)
│
└── Environmental Score (Opcional)
    ├── Modified Base Metrics
    └── Security Requirements (CR, IR, AR)
```

### Valores de Attack Vector

| Valor    | Abreviación | Descripción            | Impacto |
| -------- | ----------- | ---------------------- | ------- |
| Network  | AV:N        | Explotable remotamente | Mayor   |
| Adjacent | AV:A        | Requiere red local     |         |
| Local    | AV:L        | Requiere acceso local  |         |
| Physical | AV:P        | Requiere acceso físico | Menor   |

### Escala de Severidad

| Score      | Severidad | Color    |
| ---------- | --------- | -------- |
| 0.0        | None      | Gris     |
| 0.1 - 3.9  | Low       | Verde    |
| 4.0 - 6.9  | Medium    | Amarillo |
| 7.0 - 8.9  | High      | Naranja  |
| 9.0 - 10.0 | Critical  | Rojo     |

### Ejemplo: CVE-2021-44228 (Log4Shell)

```
Vector String: CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:C/C:H/I:H/A:H

Desglose:
- Attack Vector: Network (remotamente explotable)
- Attack Complexity: Low (fácil de explotar)
- Privileges Required: None (sin autenticación)
- User Interaction: None (sin interacción)
- Scope: Changed (afecta otros componentes)
- Confidentiality: High (acceso total a datos)
- Integrity: High (modificación total)
- Availability: High (denegación total)

Score: 10.0 (CRITICAL)
```

### Calculadora CVSS

- FIRST: https://www.first.org/cvss/calculator/3.1
- NVD: https://nvd.nist.gov/vuln-metrics/cvss/v3-calculator

---

## 📂 CWE - Common Weakness Enumeration

### ¿Qué es CWE?

Lista de debilidades de software y hardware. A diferencia de CVE (instancias específicas), CWE describe **tipos** de problemas.

### Relación CVE - CWE

```
CWE (Tipo de debilidad)
│
└── CVE (Instancia específica)
    │
    └── Ejemplo:
        CWE-89: SQL Injection
        ├── CVE-2023-XXXXX (SQLi en ProductoA)
        └── CVE-2023-YYYYY (SQLi en ProductoB)
```

### CWE Top 25 (2023)

| #   | CWE ID  | Nombre                     | Tipo      |
| --- | ------- | -------------------------- | --------- |
| 1   | CWE-787 | Out-of-bounds Write        | Memory    |
| 2   | CWE-79  | Cross-site Scripting (XSS) | Web       |
| 3   | CWE-89  | SQL Injection              | Web       |
| 4   | CWE-416 | Use After Free             | Memory    |
| 5   | CWE-78  | OS Command Injection       | Injection |
| 6   | CWE-20  | Improper Input Validation  | Input     |
| 7   | CWE-125 | Out-of-bounds Read         | Memory    |
| 8   | CWE-22  | Path Traversal             | Files     |
| 9   | CWE-352 | CSRF                       | Web       |
| 10  | CWE-434 | Unrestricted Upload        | Files     |

### Uso en Reportes

```markdown
## Vulnerabilidad: SQL Injection en Login

**CWE:** CWE-89 - Improper Neutralization of Special Elements
used in an SQL Command ('SQL Injection')

**Descripción:** El parámetro 'username' es vulnerable a inyección SQL.

**Impacto:** Un atacante puede extraer toda la base de datos.

**Remediación:** Usar prepared statements/parameterized queries.
```

---

## 🎓 Resumen

| Framework        | Propósito                    | Ejemplo                |
| ---------------- | ---------------------------- | ---------------------- |
| **MITRE ATT&CK** | Documentar TTPs de atacantes | T1059.001 - PowerShell |
| **CVE**          | Identificar vulnerabilidades | CVE-2021-44228         |
| **CVSS**         | Calificar severidad          | 10.0 Critical          |
| **CWE**          | Clasificar debilidades       | CWE-89 SQL Injection   |

---

<p align="center">
  <a href="02-metodologias-pentest.md">← Metodologías</a> |
  <a href="04-tipos-pruebas.md">Tipos de Pruebas →</a>
</p>
