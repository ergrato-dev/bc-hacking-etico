<p align="center">
  <img src="_assets/banner-bootcamp.svg" alt="Bootcamp Hacking Ético" width="100%">
</p>

# 🔐 Bootcamp Hacking Ético

> **Zero to Hero en 24 semanas** | Dedicación: 10 horas semanales (240 horas en total)

Bootcamp completo de ciberseguridad ofensiva diseñado para llevar a los estudiantes de nivel cero a un nivel intermedio, capacitándolos para realizar pruebas de penetración de forma profesional y ética.

---

> 🚧 **En construcción: 19 de 24 semanas publicadas.** Hoy están disponibles las semanas 01 a 19; el resto está pendiente y su temario puede cambiar.

## 📋 Tabla de Contenidos

- [Sobre el Bootcamp](#-sobre-el-bootcamp)
- [Requisitos Previos](#-requisitos-previos)
- [Estructura del Curso](#-estructura-del-curso)
- [Roadmap de 24 Semanas](#-roadmap-de-24-semanas)
- [Herramientas](#-herramientas)
- [Cómo Empezar](#-cómo-empezar)
- [Recursos Adicionales](#-recursos-adicionales)
- [Consideraciones Éticas](#-consideraciones-éticas)
- [Contribuir](#-contribuir)
- [Licencia](#-licencia)

---

<!-- uso-ia:inicio -->
## 🤖 Uso de IA e integridad académica

> [!IMPORTANT]
> **Puedes usar IA, pero es obligatorio declararla y citarla.** Toda entrega incluye un archivo
> `USO-IA.md`, también si no usaste IA. Sin esa declaración, la entrega no se evalúa. Ocultar el uso de
> IA se trata como plagio.

- 📜 [Política de uso de IA](docs/uso-de-ia.md): qué se declara, cómo se cita y cómo afecta la evaluación.
- 📝 [Plantilla `USO-IA.md`](docs/plantillas/USO-IA.md): cópiala en cada entrega.

Este material se elaboró con asistencia de IA generativa. El autor del bootcamp responde por su contenido.
<!-- uso-ia:fin -->

---

## 🎯 Sobre el Bootcamp

Este bootcamp está diseñado con un enfoque **100% práctico**, donde cada concepto teórico se acompaña de ejercicios hands-on en entornos controlados.

### ¿Qué aprenderás?

- 🌐 Fundamentos de redes y protocolos TCP/IP
- 🐧 Dominio de Linux y línea de comandos
- 🔍 Técnicas de reconocimiento y OSINT
- 📡 Escaneo y análisis de vulnerabilidades
- 💥 Explotación con Metasploit y herramientas manuales
- 🌍 Web Hacking (OWASP Top 10:2025) y pruebas a APIs
- 🚀 Post-explotación y escalada de privilegios
- 🏢 Active Directory, contenedores, nube y aplicaciones con LLM
- 📝 Documentación profesional de hallazgos

### ¿Para quién es?

- Principiantes absolutos en ciberseguridad
- Desarrolladores que quieren entender seguridad ofensiva
- Administradores de sistemas buscando especializarse
- Entusiastas de la tecnología con curiosidad por el hacking ético

### Relación con Cybersecurity

Este bootcamp cubre el **ataque autorizado** en laboratorio y su reporte. [Bootcamp Cybersecurity](https://github.com/ergrato-dev/bc-cybersecurity) cubre la **defensa**: prevenir, detectar, mitigar y responder.

- **Orden sugerido**: primero Cybersecurity, después este. Es una recomendación, no un requisito: aquí se empieza desde cero.
- **Temas compartidos**: OWASP Top 10, CVE/CVSS, APIs, contenedores, nube y LLM aparecen en ambos. Aquí se estudian para explotar en laboratorio y reportar; allá, para mitigar y priorizar.

---

## 📚 Requisitos Previos

| Requisito            | Descripción                                 |
| -------------------- | ------------------------------------------- |
| 💻 **Hardware**      | Mínimo 8GB RAM, 50GB espacio libre          |
| 🖥️ **Software**      | VirtualBox o VMware instalado               |
| 🌐 **Internet**      | Conexión estable para descargar ISOs y labs |
| 🧠 **Conocimientos** | Ninguno, empezamos desde cero               |
| ⏰ **Tiempo**        | 10 horas semanales de dedicación             |

---

## 📂 Estructura del Curso

Cada semana sigue la misma estructura organizada:

```
bootcamp/
└── semana-XX/
    ├── README.md          # Índice y resumen de la semana
    ├── 0-assets/          # Imágenes y diagramas (SVG, dark mode)
    ├── 1-teoria/          # Contenido teórico detallado
    ├── 2-ejercicios/      # Prácticas guiadas paso a paso
    ├── 3-proyecto/        # Proyecto práctico de la semana
    ├── 4-recursos/        # Material adicional y referencias
    └── 5-glosario/        # Términos y definiciones clave
```

---

## 🗺️ Roadmap de 24 Semanas

### Fase 1: Fundamentos (Semanas 1-4)

| Semana | Tema | Descripción |
| --- | --- | --- |
| [01](bootcamp/semana-01/README.md) | [Introducción al Hacking Ético](bootcamp/semana-01/README.md) | Conceptos, legalidad, setup del laboratorio |
| [02](bootcamp/semana-02/README.md) | [Fundamentos de Redes](bootcamp/semana-02/README.md) | Modelo OSI, TCP/IP, protocolos esenciales |
| [03](bootcamp/semana-03/README.md) | [Linux para Hackers](bootcamp/semana-03/README.md) | Comandos, permisos, bash scripting básico |
| [04](bootcamp/semana-04/README.md) | [Terminología de Seguridad](bootcamp/semana-04/README.md) | CVE, exploits, payloads, metodologías |

### Fase 2: Reconocimiento (Semanas 5-6)

| Semana | Tema | Descripción |
| --- | --- | --- |
| 05 | OSINT y Footprinting | Recolección de información pública |
| 06 | Enumeración Activa | DNS, subdominios, tecnologías web |

### Fase 3: Escaneo (Semana 7)

| Semana | Tema | Descripción |
| --- | --- | --- |
| 07 | Escaneo con Nmap | Técnicas de escaneo, scripts NSE |

### Fase 4: Web Hacking (Semanas 8-11)

| Semana | Tema | Descripción |
| --- | --- | --- |
| 08 | Web Hacking I | Burp Suite básico, OWASP Top 10:2025: inyección, XSS, autenticación |
| 09 | Web Hacking II | OWASP Top 10:2025: IDOR, control de acceso, configuración insegura |
| 10 | Burp Suite Avanzado | Intruder, Repeater, extensiones |
| 11 | Pruebas a APIs | Autorización por objeto y función, OWASP API Security Top 10 |

### Fase 5: Vulnerabilidades y Explotación (Semanas 12-15)

| Semana | Tema | Descripción |
| --- | --- | --- |
| 12 | Análisis de Vulnerabilidades | Nessus, OpenVAS, interpretación de resultados |
| 13 | Introducción a Metasploit | Framework, módulos, primeros exploits |
| 14 | Explotación Manual | Exploits públicos, compilación, ejecución |
| 15 | Ataques a Credenciales | Hashes, diccionarios, password spraying, mitigaciones |

### Fase 6: Privilegios y Active Directory (Semanas 16-19)

| Semana | Tema | Descripción |
| --- | --- | --- |
| 16 | Escalada de Privilegios en Linux | SUID, sudo, cron, servicios, LinPEAS |
| 17 | Escalada de Privilegios en Windows | Servicios, permisos, tokens, WinPEAS |
| 18 | Active Directory I | Arquitectura, Kerberos, enumeración |
| 19 | Active Directory II | Ataques comunes, detección y mitigación |

### Fase 7: Post-Explotación y Entornos Modernos (Semanas 20-22)

| Semana | Tema | Descripción |
| --- | --- | --- |
| 20 | Post-Explotación | Persistencia, pivoting, exfiltración |
| 21 | Contenedores y Nube | Configuraciones inseguras, secretos, permisos |
| 22 | Aplicaciones con LLM | Prompt injection, OWASP Top 10 for LLM Applications 2025 |

### Fase 8: Reporte y Cierre (Semanas 23-24)

| Semana | Tema | Descripción |
| --- | --- | --- |
| 23 | Reporting Profesional | Documentación, informes, aspectos legales |
| 24 | Pentest Integrador | Prueba completa en laboratorio, reporte y sustentación |

Desde la semana 08, cada proyecto entrega sus hallazgos en formato de reporte.

Índice de avance: [bootcamp/README.md](bootcamp/README.md).

---

## 🛠️ Herramientas

### Sistema Operativo

- **Kali Linux** - Distribución principal para pentesting

### Reconocimiento

- theHarvester, Maltego, Shodan, Google Dorks

### Escaneo

- Nmap, Nessus, Nikto, WhatWeb

### Explotación

- Metasploit Framework, SearchSploit, msfvenom

### Web Hacking

- Burp Suite, OWASP ZAP, SQLMap, Gobuster

### Post-Explotación

- Mimikatz, LinPEAS, WinPEAS, Chisel

---

## 🚀 Cómo Empezar

### 1. Clona el repositorio

```bash
git clone https://github.com/ergrato-dev/bc-hacking-etico.git
cd bc-hacking-etico
```

### 2. Configura tu laboratorio

```bash
# Descarga Kali Linux
# https://www.kali.org/get-kali/

# Importa la VM en VirtualBox/VMware
# Configura red en modo NAT o Host-Only
```

### 3. Empieza con la Semana 01

```bash
cd bootcamp/semana-01
cat README.md
```

---

## 📖 Recursos Adicionales

| Recurso                                                     | Descripción                             |
| ----------------------------------------------------------- | --------------------------------------- |
| [Hack The Box](https://www.hackthebox.com/)                 | Plataforma de labs y CTFs               |
| [TryHackMe](https://tryhackme.com/)                         | Laboratorios guiados para principiantes |
| [PortSwigger Academy](https://portswigger.net/web-security) | Curso gratuito de web security          |
| [OWASP](https://owasp.org/)                                 | Recursos de seguridad web               |
| [MITRE ATT&CK](https://attack.mitre.org/)                   | Framework de técnicas de ataque         |
| [ExploitDB](https://www.exploit-db.com/)                    | Base de datos de exploits               |

---

## ⚠️ Consideraciones Éticas

> **IMPORTANTE**: Este bootcamp es **exclusivamente educativo**.

### ✅ Lo que DEBES hacer:

- Practicar solo en entornos autorizados (labs, CTFs, tus propias máquinas)
- Obtener autorización escrita antes de cualquier prueba real
- Reportar vulnerabilidades de forma responsable
- Respetar la privacidad y confidencialidad

### ❌ Lo que NO debes hacer:

- Atacar sistemas sin autorización explícita
- Usar técnicas aprendidas para actividades ilegales
- Compartir información sensible obtenida en labs
- Ignorar las leyes locales de ciberseguridad

### 📜 Marco Legal

Las actividades de hacking sin autorización son ilegales en la mayoría de países:

- 🇪🇸 España: Código Penal Art. 197, 264
- 🇲🇽 México: Código Penal Federal Art. 211
- 🇦🇷 Argentina: Ley 26.388
- 🇨🇴 Colombia: Ley 1273 de 2009

---

## 🤝 Contribuir

¿Encontraste un error? ¿Tienes sugerencias? ¡Las contribuciones son bienvenidas!

1. Fork el repositorio
2. Crea una rama (`git checkout -b feat/mi-mejora`)
3. Commit tus cambios siguiendo [Conventional Commits](https://www.conventionalcommits.org/)
4. Push a la rama (`git push origin feat/mi-mejora`)
5. Abre un Pull Request

---

## 📄 Licencia

Este proyecto está bajo la licencia MIT. Ver [LICENSE](LICENSE) para más detalles.

---

<p align="center">
  <strong>Happy Ethical Hacking! 🎯</strong>
  <br>
  <sub>Recuerda: Con gran poder viene gran responsabilidad.</sub>
</p>
