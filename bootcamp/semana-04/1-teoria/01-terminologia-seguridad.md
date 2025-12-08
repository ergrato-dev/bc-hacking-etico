# 📖 Terminología de Seguridad

<img src="../0-assets/01-terminologia-seguridad.svg" alt="Terminología de Seguridad" width="100%">

---

## 🎯 Objetivos de Aprendizaje

- Dominar el vocabulario esencial de ciberseguridad
- Comprender la diferencia entre términos similares
- Conocer acrónimos y siglas del sector
- Hablar el mismo idioma que los profesionales

---

## 📚 Conceptos Fundamentales

### Triada CIA (Confidentiality, Integrity, Availability)

Los tres pilares de la seguridad de la información:

| Pilar                | Definición                                         | Amenaza      | Ejemplo             |
| -------------------- | -------------------------------------------------- | ------------ | ------------------- |
| **Confidencialidad** | Solo usuarios autorizados acceden a la información | Divulgación  | Robo de contraseñas |
| **Integridad**       | La información no es alterada sin autorización     | Modificación | Manipular logs      |
| **Disponibilidad**   | La información está accesible cuando se necesita   | Destrucción  | Ataque DDoS         |

```
          Confidencialidad
               /\
              /  \
             /    \
            /  CIA \
           /________\
   Integridad      Disponibilidad
```

---

## 🔐 Vulnerabilidad, Amenaza, Riesgo y Exploit

### Definiciones Clave

| Término            | Definición                                                 | Ejemplo                                     |
| ------------------ | ---------------------------------------------------------- | ------------------------------------------- |
| **Vulnerabilidad** | Debilidad en un sistema que puede ser explotada            | Puerto SSH abierto sin autenticación fuerte |
| **Amenaza**        | Potencial peligro que puede explotar una vulnerabilidad    | Atacante externo, empleado descontento      |
| **Riesgo**         | Probabilidad de que una amenaza explote una vulnerabilidad | Alto riesgo si el servidor es público       |
| **Exploit**        | Código o técnica que aprovecha una vulnerabilidad          | Script que explota CVE-2021-44228           |

### Fórmula del Riesgo

```
Riesgo = Amenaza × Vulnerabilidad × Impacto
```

O también:

```
Riesgo = Probabilidad × Impacto
```

---

## 🎭 Tipos de Atacantes

### Por Motivación

| Tipo              | Motivación                | Objetivo                   | Ejemplo                           |
| ----------------- | ------------------------- | -------------------------- | --------------------------------- |
| **Script Kiddie** | Diversión, ego            | Cualquiera fácil           | Usar herramientas sin entenderlas |
| **Hacktivista**   | Ideología política/social | Gobiernos, corporaciones   | Anonymous                         |
| **Criminal**      | Dinero                    | Datos valiosos, ransomware | Grupos de ransomware              |
| **Estado-Nación** | Espionaje, sabotaje       | Infraestructura crítica    | APT29, APT28                      |
| **Insider**       | Venganza, dinero          | Empleador                  | Empleado descontento              |

### Por Conocimiento (Sombreros)

| Sombrero      | Descripción                       | Legalidad     |
| ------------- | --------------------------------- | ------------- |
| **White Hat** | Hacker ético, autorizado          | ✅ Legal      |
| **Black Hat** | Hacker malicioso                  | ❌ Ilegal     |
| **Gray Hat**  | Sin autorización pero sin malicia | ⚠️ Zona gris  |
| **Red Hat**   | Atacan a black hats               | ⚠️ Vigilantes |

---

## 🔓 Tipos de Ataques

### Por Vector

| Categoría   | Ataques                           | Objetivo            |
| ----------- | --------------------------------- | ------------------- |
| **Red**     | MitM, Sniffing, ARP Spoofing      | Interceptar tráfico |
| **Web**     | SQLi, XSS, CSRF, LFI/RFI          | Aplicaciones web    |
| **Sistema** | Buffer Overflow, Escalada PrivEsc | Sistemas operativos |
| **Social**  | Phishing, Pretexting, Tailgating  | Personas            |
| **Físico**  | Dumpster diving, Shoulder surfing | Acceso físico       |

### Ataques Comunes - Definiciones

**Phishing:**

> Técnica de ingeniería social que suplanta identidad para robar credenciales.

**Man-in-the-Middle (MitM):**

> Atacante se posiciona entre dos partes para interceptar comunicaciones.

**SQL Injection (SQLi):**

> Inyección de código SQL malicioso en entradas de usuario.

**Cross-Site Scripting (XSS):**

> Inyección de scripts maliciosos en páginas web vistas por otros usuarios.

**Denial of Service (DoS/DDoS):**

> Saturar un servicio para que no esté disponible para usuarios legítimos.

**Ransomware:**

> Malware que cifra datos y exige pago para recuperarlos.

---

## 🛡️ Defensas y Controles

### Tipos de Controles

| Tipo              | Función                       | Ejemplos                      |
| ----------------- | ----------------------------- | ----------------------------- |
| **Preventivo**    | Evitar que ocurra             | Firewall, antivirus, cifrado  |
| **Detectivo**     | Identificar cuando ocurre     | IDS, SIEM, logs               |
| **Correctivo**    | Reparar después del incidente | Backups, parches              |
| **Disuasivo**     | Desalentar atacantes          | Advertencias legales, cámaras |
| **Compensatorio** | Alternativa cuando otro falla | 2FA si contraseña es débil    |

### Términos de Defensa

| Término        | Definición                                        |
| -------------- | ------------------------------------------------- |
| **Firewall**   | Filtra tráfico de red según reglas                |
| **IDS**        | Intrusion Detection System - Detecta ataques      |
| **IPS**        | Intrusion Prevention System - Detecta y bloquea   |
| **SIEM**       | Centraliza y correlaciona logs de seguridad       |
| **WAF**        | Web Application Firewall - Protege apps web       |
| **EDR**        | Endpoint Detection & Response - Protege endpoints |
| **Zero Trust** | No confiar en nada, verificar todo                |

---

## 📋 Acrónimos Esenciales

### Vulnerabilidades y Estándares

| Acrónimo | Significado                          | Uso                                   |
| -------- | ------------------------------------ | ------------------------------------- |
| **CVE**  | Common Vulnerabilities and Exposures | Identificador único de vulnerabilidad |
| **CVSS** | Common Vulnerability Scoring System  | Puntuación de severidad (0-10)        |
| **CWE**  | Common Weakness Enumeration          | Clasificación de debilidades          |
| **NVD**  | National Vulnerability Database      | Base de datos de NIST                 |

### Organizaciones

| Acrónimo  | Significado                                    |
| --------- | ---------------------------------------------- |
| **NIST**  | National Institute of Standards and Technology |
| **OWASP** | Open Web Application Security Project          |
| **SANS**  | SysAdmin, Audit, Network, Security             |
| **MITRE** | Organización sin fines de lucro (ATT&CK)       |
| **FIRST** | Forum of Incident Response and Security Teams  |

### Certificaciones

| Certificación         | Enfoque                                             |
| --------------------- | --------------------------------------------------- |
| **CEH**               | Certified Ethical Hacker                            |
| **OSCP**              | Offensive Security Certified Professional           |
| **CISSP**             | Certified Information Systems Security Professional |
| **CompTIA Security+** | Fundamentos de seguridad                            |
| **eJPT**              | eLearnSecurity Junior Penetration Tester            |

---

## 🔄 Ciclo de Vida de un Ataque (Cyber Kill Chain)

Modelo de Lockheed Martin:

```
1. Reconocimiento    → Investigar objetivo
        ↓
2. Weaponization     → Crear payload malicioso
        ↓
3. Delivery          → Enviar al objetivo (email, web)
        ↓
4. Exploitation      → Explotar vulnerabilidad
        ↓
5. Installation      → Instalar malware/backdoor
        ↓
6. Command & Control → Establecer canal C2
        ↓
7. Actions on Objective → Cumplir objetivo final
```

---

## 💡 Términos de Pentesting

| Término                 | Definición                         |
| ----------------------- | ---------------------------------- |
| **Scope**               | Alcance definido de la prueba      |
| **Rules of Engagement** | Reglas que limitan las acciones    |
| **Footprinting**        | Recolección de información pasiva  |
| **Enumeration**         | Extracción activa de información   |
| **Pivoting**            | Moverse lateralmente en la red     |
| **Persistence**         | Mantener acceso después del ataque |
| **Exfiltration**        | Extraer datos del objetivo         |
| **Cleanup**             | Eliminar rastros del ataque        |

---

## 🎓 Resumen

| Categoría  | Conceptos Clave                                   |
| ---------- | ------------------------------------------------- |
| Pilares    | CIA: Confidencialidad, Integridad, Disponibilidad |
| Riesgo     | Vulnerabilidad + Amenaza + Impacto                |
| Atacantes  | White/Black/Gray Hat, APT, Script Kiddie          |
| Ataques    | Phishing, SQLi, XSS, MitM, Ransomware             |
| Defensa    | Firewall, IDS/IPS, SIEM, EDR, Zero Trust          |
| Estándares | CVE, CVSS, CWE, MITRE ATT&CK                      |

---

<p align="center">
  <a href="../README.md">← Índice</a> |
  <a href="02-metodologias-pentest.md">Metodologías →</a>
</p>
