<p align="center">
  <img src="_assets/banner-bootcamp.svg" alt="Bootcamp Hacking Ético" width="100%">
</p>

# 🔐 Bootcamp Hacking Ético

> **Zero to Hero en 16 semanas** | Dedicación: 4 horas semanales

Bootcamp completo de ciberseguridad ofensiva diseñado para llevar a los estudiantes de nivel cero a un nivel intermedio, capacitándolos para realizar pruebas de penetración de forma profesional y ética.

---

> 🚧 **En construcción: 4 de 16 semanas publicadas.** Hoy están disponibles las semanas 01 a 04; el resto está pendiente y su temario puede cambiar.

## 📋 Tabla de Contenidos

- [Sobre el Bootcamp](#-sobre-el-bootcamp)
- [Requisitos Previos](#-requisitos-previos)
- [Estructura del Curso](#-estructura-del-curso)
- [Roadmap de 16 Semanas](#-roadmap-de-16-semanas)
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
- 🌍 Web Hacking (OWASP Top 10)
- 🚀 Post-explotación y escalada de privilegios
- 📝 Documentación profesional de hallazgos

### ¿Para quién es?

- Principiantes absolutos en ciberseguridad
- Desarrolladores que quieren entender seguridad ofensiva
- Administradores de sistemas buscando especializarse
- Entusiastas de la tecnología con curiosidad por el hacking ético

---

## 📚 Requisitos Previos

| Requisito            | Descripción                                 |
| -------------------- | ------------------------------------------- |
| 💻 **Hardware**      | Mínimo 8GB RAM, 50GB espacio libre          |
| 🖥️ **Software**      | VirtualBox o VMware instalado               |
| 🌐 **Internet**      | Conexión estable para descargar ISOs y labs |
| 🧠 **Conocimientos** | Ninguno, empezamos desde cero               |
| ⏰ **Tiempo**        | 4 horas semanales de dedicación             |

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

## 🗺️ Roadmap de 16 Semanas

### Fase 1: Fundamentos (Semanas 1-4)

| Semana                    | Tema                          | Descripción                                 |
| ------------------------- | ----------------------------- | ------------------------------------------- |
| [01](bootcamp/semana-01/) | Introducción al Hacking Ético | Conceptos, legalidad, setup del laboratorio |
| [02](bootcamp/semana-02/) | Fundamentos de Redes          | Modelo OSI, TCP/IP, protocolos esenciales   |
| [03](bootcamp/semana-03/) | Linux para Hackers            | Comandos, permisos, bash scripting básico   |
| [04](bootcamp/semana-04/) | Terminología de Seguridad     | CVE, exploits, payloads, metodologías       |

### Fase 2: Reconocimiento (Semanas 5-6)

| Semana                    | Tema                 | Descripción                        |
| ------------------------- | -------------------- | ---------------------------------- |
| [05](bootcamp/semana-05/) | OSINT y Footprinting | Recolección de información pública |
| [06](bootcamp/semana-06/) | Enumeración Activa   | DNS, subdominios, tecnologías web  |

### Fase 3: Escaneo (Semanas 7-8)

| Semana                    | Tema                         | Descripción                                   |
| ------------------------- | ---------------------------- | --------------------------------------------- |
| [07](bootcamp/semana-07/) | Escaneo con Nmap             | Técnicas de escaneo, scripts NSE              |
| [08](bootcamp/semana-08/) | Análisis de Vulnerabilidades | Nessus, OpenVAS, interpretación de resultados |

### Fase 4: Explotación (Semanas 9-11)

| Semana                    | Tema                      | Descripción                               |
| ------------------------- | ------------------------- | ----------------------------------------- |
| [09](bootcamp/semana-09/) | Introducción a Metasploit | Framework, módulos, primeros exploits     |
| [10](bootcamp/semana-10/) | Explotación Manual        | Exploits públicos, compilación, ejecución |
| [11](bootcamp/semana-11/) | Escalada de Privilegios   | Linux y Windows privesc techniques        |

### Fase 5: Web Hacking (Semanas 12-14)

| Semana                    | Tema                   | Descripción                     |
| ------------------------- | ---------------------- | ------------------------------- |
| [12](bootcamp/semana-12/) | OWASP Top 10 (Parte 1) | Injection, Broken Auth, XSS     |
| [13](bootcamp/semana-13/) | OWASP Top 10 (Parte 2) | IDOR, Security Misconfig, más   |
| [14](bootcamp/semana-14/) | Burp Suite Avanzado    | Intruder, Repeater, extensiones |

### Fase 6: Post-Explotación y Cierre (Semanas 15-16)

| Semana                    | Tema                  | Descripción                               |
| ------------------------- | --------------------- | ----------------------------------------- |
| [15](bootcamp/semana-15/) | Post-Explotación      | Persistencia, pivoting, exfiltración      |
| [16](bootcamp/semana-16/) | Reporting Profesional | Documentación, informes, aspectos legales |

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
git clone https://github.com/tu-usuario/bc-hacking-etico.git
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
