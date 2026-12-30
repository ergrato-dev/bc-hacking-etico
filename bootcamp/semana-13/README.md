# 🎯 Semana 13: Introducción a Metasploit

<img src="0-assets/01-msf-modulos.svg" alt="Módulos de Metasploit" width="100%">

## Fase: Análisis y Explotación (Semana 13)

---

## 🎯 Objetivos

Al finalizar esta semana, serás capaz de:

- ✅ Entender la arquitectura y los módulos de Metasploit
- ✅ Seguir el flujo search → use → set → exploit
- ✅ Usar payloads, shells reversas y Meterpreter
- ✅ Generar payloads con msfvenom y recibirlos con multi/handler
- ✅ Documentar una cadena de explotación en formato de informe

---

## 📚 Contenido

### 1. Teoría (3 h)

| Archivo | Tema | Duración |
| --- | --- | --- |
| [01-arquitectura-metasploit.md](1-teoria/01-arquitectura-metasploit.md) | Arquitectura de Metasploit | 45 min |
| [02-flujo-explotacion.md](1-teoria/02-flujo-explotacion.md) | El flujo de explotación | 45 min |
| [03-payloads-meterpreter.md](1-teoria/03-payloads-meterpreter.md) | Payloads y Meterpreter | 45 min |
| [04-msfvenom-auxiliares.md](1-teoria/04-msfvenom-auxiliares.md) | msfvenom y auxiliares | 45 min |

### 2. Ejercicios (3,7 h)

| Archivo | Práctica | Duración |
| --- | --- | --- |
| [01-msfconsole.md](2-ejercicios/01-msfconsole.md) | msfconsole y la base de datos | 50 min |
| [02-explotar-metasploitable.md](2-ejercicios/02-explotar-metasploitable.md) | Explotar Metasploitable 2 | 60 min |
| [03-meterpreter-msfvenom.md](2-ejercicios/03-meterpreter-msfvenom.md) | Meterpreter y msfvenom | 60 min |
| [04-auxiliares.md](2-ejercicios/04-auxiliares.md) | Auxiliares y post | 50 min |

### 3. Proyecto (3,5 h)

| Archivo | Descripción |
| --- | --- |
| [proyecto-explotacion-metasploit.md](3-proyecto/proyecto-explotacion-metasploit.md) | Compromiso de un objetivo con Metasploit e informe de la cadena |

### 4. Recursos y glosario

- [📖 Lecturas](4-recursos/01-lecturas.md)
- [📺 Documentación oficial](4-recursos/02-videos.md)
- [🛠️ Herramientas](4-recursos/03-herramientas.md)
- [📓 Glosario](5-glosario/glosario-metasploit.md): de aquí salen las preguntas del quiz de la siguiente clase

---

## ⏱️ Tiempo estimado

| Actividad | Tiempo |
| --- | --- |
| Teoría | 3,0 h |
| Ejercicios | 3,7 h |
| Proyecto | 3,5 h |
| **Total** | **10 h** |

---

## 📌 Prerrequisitos

- ✅ Semana 12 (Análisis de vulnerabilidades) completada
- ✅ Metasploitable 2 en red host-only
- ✅ Kali con Metasploit y msfdb inicializado

---

## ⚠️ Nota ética y legal

Metasploit ejecuta código en el sistema objetivo: es explotación real. Algunos exploits pueden tumbar el servicio. Úsalo únicamente contra tus VMs de laboratorio o salas autorizadas (TryHackMe, HackTheBox), nunca en producción sin acuerdo explícito. msfvenom genera malware funcional: solo para entregas simuladas en laboratorio. Demuestra el acceso sin destruir ni exfiltrar datos reales, y entiende cada módulo que lanzas. Comprometer un sistema ajeno sin autorización escrita es delito grave (Ley 1273 de 2009).

---

## 🔗 Navegación

| ← Anterior | Siguiente → |
| --- | --- |
| [Semana 12: Análisis de Vulnerabilidades](../semana-12/README.md) | [Semana 14: Explotación Manual](../semana-14/README.md) |

<p align="center"><em>Semana 13 de 24 • Introducción a Metasploit</em></p>
