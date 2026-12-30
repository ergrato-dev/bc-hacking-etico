# 🐧 Semana 16: Escalada de Privilegios en Linux

<img src="0-assets/01-privesc-objetivo.svg" alt="Objetivo de la escalada" width="100%">

## Fase: Post-Explotación y Movimiento (Semana 16)

---

## 🎯 Objetivos

Al finalizar esta semana, serás capaz de:

- ✅ Entender el modelo de permisos y el objetivo de la escalada
- ✅ Enumerar un sistema a mano y con linpeas/pspy
- ✅ Explotar sudo, SUID, cron, PATH y capabilities
- ✅ Valorar los exploits de kernel y sus riesgos
- ✅ Documentar una ruta de escalada con su remediación

---

## 📚 Contenido

### 1. Teoría (3 h)

| Archivo | Tema | Duración |
| --- | --- | --- |
| [01-fundamentos-privesc-linux.md](1-teoria/01-fundamentos-privesc-linux.md) | Fundamentos de la escalada en Linux | 45 min |
| [02-vectores-comunes.md](1-teoria/02-vectores-comunes.md) | Vectores comunes de escalada | 45 min |
| [03-kernel-servicios.md](1-teoria/03-kernel-servicios.md) | Exploits de kernel y servicios | 45 min |
| [04-automatizacion-metodologia.md](1-teoria/04-automatizacion-metodologia.md) | Automatización y metodología | 45 min |

### 2. Ejercicios (3,8 h)

| Archivo | Práctica | Duración |
| --- | --- | --- |
| [01-enumeracion.md](2-ejercicios/01-enumeracion.md) | Enumeración para escalar | 55 min |
| [02-sudo-suid.md](2-ejercicios/02-sudo-suid.md) | sudo y SUID con GTFOBins | 60 min |
| [03-cron-path-caps.md](2-ejercicios/03-cron-path-caps.md) | cron, PATH y capabilities | 60 min |
| [04-kernel-cadena.md](2-ejercicios/04-kernel-cadena.md) | Kernel y cadena completa | 55 min |

### 3. Proyecto (3,5 h)

| Archivo | Descripción |
| --- | --- |
| [proyecto-privesc-linux.md](3-proyecto/proyecto-privesc-linux.md) | Escalada de usuario a root en Linux con informe de la ruta |

### 4. Recursos y glosario

- [📖 Lecturas](4-recursos/01-lecturas.md)
- [📺 Documentación oficial](4-recursos/02-videos.md)
- [🛠️ Herramientas](4-recursos/03-herramientas.md)
- [📓 Glosario](5-glosario/glosario-privesc-linux.md): de aquí salen las preguntas del quiz de la siguiente clase

---

## ⏱️ Tiempo estimado

| Actividad | Tiempo |
| --- | --- |
| Teoría | 3,0 h |
| Ejercicios | 3,8 h |
| Proyecto | 3,5 h |
| **Total** | **10 h** |

---

## 📌 Prerrequisitos

- ✅ Semana 15 (Ataques a credenciales) completada
- ✅ Kali con linpeas, pspy, searchsploit
- ✅ Una sala de Linux PrivEsc o VM vulnerable

---

## ⚠️ Nota ética y legal

La escalada de privilegios se practica solo en tus VMs o salas autorizadas. Prefiere siempre un vector de configuración (sudo, SUID, cron) antes que un exploit de kernel: estos pueden colgar el sistema (kernel panic), algo grave en producción. Lee cualquier exploit antes de ejecutarlo y trabaja en una VM aislada. Llegar a root en un sistema ajeno sin autorización escrita es delito grave (Ley 1273 de 2009). Demuestra el acceso sin destruir el sistema ni los datos.

---

## 🔗 Navegación

| ← Anterior | Siguiente → |
| --- | --- |
| [Semana 15: Ataques a Credenciales](../semana-15/README.md) | [Semana 17: Escalada de Privilegios en Windows](../semana-17/README.md) |

<p align="center"><em>Semana 16 de 24 • Escalada de Privilegios en Linux</em></p>
