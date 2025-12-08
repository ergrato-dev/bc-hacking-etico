# 🔍 Ejercicio: Identificar y Clasificar Vulnerabilidades

## 🎯 Objetivo

Aprender a identificar, clasificar y priorizar vulnerabilidades usando CVE, CVSS y CWE.

---

## 📋 Instrucciones

En este ejercicio trabajarás con vulnerabilidades reales, aprenderás a buscarlas en bases de datos oficiales y a interpretar sus puntuaciones.

---

## 🏋️ Ejercicio 1: Búsqueda de CVEs

### Tarea

Busca información sobre las siguientes vulnerabilidades famosas:

| #   | CVE            | Nombre Común   |
| --- | -------------- | -------------- |
| 1   | CVE-2021-44228 | Log4Shell      |
| 2   | CVE-2017-0144  | EternalBlue    |
| 3   | CVE-2014-0160  | Heartbleed     |
| 4   | CVE-2021-34527 | PrintNightmare |
| 5   | CVE-2019-0708  | BlueKeep       |

### Para cada CVE, completa:

```markdown
## CVE-XXXX-XXXXX - [Nombre]

**Producto afectado:**

**Versiones vulnerables:**

**Tipo de vulnerabilidad (CWE):**

**CVSS Score:**

**Vector de ataque:**

**Impacto:**

**¿Existe exploit público?** Sí / No

**Remediación:**
```

### Recursos para búsqueda

```bash
# Bases de datos oficiales
https://nvd.nist.gov/
https://cve.mitre.org/
https://www.cvedetails.com/

# Exploits
https://www.exploit-db.com/
searchsploit <nombre>
```

---

## 🏋️ Ejercicio 2: Calcular CVSS

### Tarea

Calcula el CVSS 3.1 para los siguientes escenarios hipotéticos:

### Escenario A: SQL Injection en Login

```
Descripción:
- Aplicación web pública
- Campo de login vulnerable a SQLi
- Permite extraer toda la base de datos
- No requiere autenticación
- Afecta solo a la aplicación (no al servidor)
```

**Completa el vector:**

```
AV: ___  (Network/Adjacent/Local/Physical)
AC: ___  (Low/High)
PR: ___  (None/Low/High)
UI: ___  (None/Required)
S:  ___  (Unchanged/Changed)
C:  ___  (None/Low/High)
I:  ___  (None/Low/High)
A:  ___  (None/Low/High)

Vector String: CVSS:3.1/AV:_/AC:_/PR:_/UI:_/S:_/C:_/I:_/A:_
Score estimado: ___
```

### Escenario B: Escalada de Privilegios Local

```
Descripción:
- Requiere acceso local al sistema
- Usuario normal puede obtener root
- Explotación compleja (condiciones de carrera)
- Afecta al sistema operativo completo
```

**Completa el vector:**

```
AV: ___
AC: ___
PR: ___
UI: ___
S:  ___
C:  ___
I:  ___
A:  ___

Vector String: CVSS:3.1/AV:_/AC:_/PR:_/UI:_/S:_/C:_/I:_/A:_
Score estimado: ___
```

### Escenario C: XSS Reflejado

```
Descripción:
- Requiere que víctima haga clic en enlace
- Permite robar cookies de sesión
- Aplicación interna (no pública)
- Solo afecta al usuario que hace clic
```

**Completa el vector y calcula score:**

---

## 🏋️ Ejercicio 3: Clasificar con CWE

### Tarea

Asocia cada vulnerabilidad con su CWE correspondiente:

| Vulnerabilidad           | CWE ID     | Nombre CWE |
| ------------------------ | ---------- | ---------- |
| SQL Injection            | CWE-\_\_\_ |            |
| Cross-Site Scripting     | CWE-\_\_\_ |            |
| Path Traversal           | CWE-\_\_\_ |            |
| Buffer Overflow          | CWE-\_\_\_ |            |
| Hardcoded Credentials    | CWE-\_\_\_ |            |
| Command Injection        | CWE-\_\_\_ |            |
| Insecure Deserialization | CWE-\_\_\_ |            |
| SSRF                     | CWE-\_\_\_ |            |

### Opciones de CWE

- CWE-79
- CWE-89
- CWE-22
- CWE-787
- CWE-798
- CWE-78
- CWE-502
- CWE-918

---

## 🏋️ Ejercicio 4: Análisis de Reporte Nessus

### Escenario

Has ejecutado un escaneo con Nessus y obtienes estos resultados:

```
Vulnerabilidades encontradas:
├── Critical (5)
│   ├── MS17-010: EternalBlue (CVE-2017-0144)
│   ├── Apache Struts RCE (CVE-2017-5638)
│   └── Jenkins RCE (CVE-2019-1003000)
│
├── High (12)
│   ├── SSL/TLS: POODLE
│   ├── SSH Weak Algorithms
│   └── Default Credentials (admin:admin)
│
├── Medium (28)
│   ├── Missing HTTP Security Headers
│   ├── Directory Listing Enabled
│   └── PHP Version Disclosure
│
└── Low (45)
    ├── Server Banner Disclosure
    └── ICMP Timestamp Response
```

### Tarea

1. **Prioriza** las 5 vulnerabilidades más urgentes a remediar
2. **Justifica** por qué en ese orden
3. **Propón** remediación para cada una

**Formato de respuesta:**

```markdown
## Priorización de Remediación

### 1. [Nombre de vulnerabilidad]

- **CVE/Severidad:**
- **Justificación:**
- **Remediación:**
- **Tiempo estimado:**

### 2. [Siguiente...]
```

---

## 🏋️ Ejercicio 5: Búsqueda Práctica

### Tarea

Usa `searchsploit` para encontrar exploits:

```bash
# Instalar si no está disponible
sudo apt install exploitdb

# Buscar exploits
searchsploit apache 2.4
searchsploit wordpress 5
searchsploit windows smb
```

### Preguntas

1. ¿Cuántos exploits hay para Apache 2.4.x?
2. ¿Hay exploits de tipo "Remote" para WordPress 5.x?
3. ¿Cuál es el CVE asociado a EternalBlue en searchsploit?

---

## ✅ Entregables

1. [ ] Ficha completa de 5 CVEs famosos
2. [ ] Cálculo CVSS de 3 escenarios
3. [ ] Tabla de clasificación CWE
4. [ ] Priorización de vulnerabilidades
5. [ ] Capturas de searchsploit

---

## 📊 Rúbrica de Evaluación

| Criterio                        | Puntos  |
| ------------------------------- | ------- |
| CVEs correctamente documentados | 25      |
| Cálculos CVSS correctos         | 25      |
| Clasificación CWE correcta      | 20      |
| Priorización justificada        | 20      |
| Uso de herramientas             | 10      |
| **Total**                       | **100** |

---

<p align="center">
  <a href="../1-teoria/04-tipos-pruebas.md">← Teoría</a> |
  <a href="02-mapeo-mitre.md">Siguiente Ejercicio →</a>
</p>
