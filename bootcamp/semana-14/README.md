# 🔧 Semana 14: Explotación Manual

<img src="0-assets/01-manual-vs-framework.svg" alt="Manual vs framework" width="100%">

## Fase: Análisis y Explotación (Semana 14)

---

## 🎯 Objetivos

Al finalizar esta semana, serás capaz de:

- ✅ Entender cuándo y por qué explotar sin Metasploit
- ✅ Montar y estabilizar shells con netcat y socat
- ✅ Leer, adaptar y ejecutar exploits públicos con seguridad
- ✅ Convertir vulnerabilidades web en RCE y encadenar fallos
- ✅ Documentar una cadena de explotación manual en informe

---

## 📚 Contenido

### 1. Teoría (3 h)

| Archivo | Tema | Duración |
| --- | --- | --- |
| [01-por-que-manual.md](1-teoria/01-por-que-manual.md) | Explotación manual: por qué y cómo | 45 min |
| [02-shells-manuales.md](1-teoria/02-shells-manuales.md) | Shells manuales y estabilización | 45 min |
| [03-adaptar-exploits.md](1-teoria/03-adaptar-exploits.md) | Leer y adaptar exploits | 45 min |
| [04-web-a-rce.md](1-teoria/04-web-a-rce.md) | De vulnerabilidad web a RCE | 45 min |

### 2. Ejercicios (3,8 h)

| Archivo | Práctica | Duración |
| --- | --- | --- |
| [01-shells-netcat.md](2-ejercicios/01-shells-netcat.md) | Shells con netcat | 55 min |
| [02-adaptar-exploit.md](2-ejercicios/02-adaptar-exploit.md) | Adaptar un exploit público | 60 min |
| [03-web-a-rce.md](2-ejercicios/03-web-a-rce.md) | De vulnerabilidad web a shell | 60 min |
| [04-encadenar.md](2-ejercicios/04-encadenar.md) | Encadenar vulnerabilidades | 55 min |

### 3. Proyecto (3,5 h)

| Archivo | Descripción |
| --- | --- |
| [proyecto-explotacion-manual.md](3-proyecto/proyecto-explotacion-manual.md) | Compromiso de un objetivo sin framework, con informe de la cadena |

### 4. Recursos y glosario

- [📖 Lecturas](4-recursos/01-lecturas.md)
- [📺 Documentación oficial](4-recursos/02-videos.md)
- [🛠️ Herramientas](4-recursos/03-herramientas.md)
- [📓 Glosario](5-glosario/glosario-explotacion.md): de aquí salen las preguntas del quiz de la siguiente clase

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

- ✅ Semana 13 (Metasploit) completada
- ✅ Metasploitable 2 o una VM de VulnHub
- ✅ Kali con netcat, socat, gcc, searchsploit

---

## ⚠️ Nota ética y legal

La explotación manual ejecuta código real en el objetivo. Lee SIEMPRE un exploit antes de ejecutarlo: un PoC de internet puede ser un troyano contra ti, así que trabaja en una VM de laboratorio aislada. Algunos exploits (sobre todo de corrupción de memoria) pueden tumbar el servicio: nunca en producción sin acuerdo. Las reverse shells y webshells son acceso no autorizado si el objetivo no es tuyo o autorizado. Demuestra el acceso sin destruir datos. Comprometer un sistema ajeno sin autorización escrita es delito grave (Ley 1273 de 2009).

---

## 🔗 Navegación

| ← Anterior | Siguiente → |
| --- | --- |
| [Semana 13: Introducción a Metasploit](../semana-13/README.md) | [Semana 15: Ataques a Credenciales](../semana-15/README.md) |

<p align="center"><em>Semana 14 de 24 • Explotación Manual</em></p>
