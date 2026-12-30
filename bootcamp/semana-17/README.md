# 🪟 Semana 17: Escalada de Privilegios en Windows

<img src="0-assets/01-windows-privesc.svg" alt="Escalada en Windows" width="100%">

## Fase: Post-Explotación y Movimiento (Semana 17)

---

## 🎯 Objetivos

Al finalizar esta semana, serás capaz de:

- ✅ Entender el modelo de seguridad de Windows: SYSTEM, tokens, UAC
- ✅ Reconocer los privilegios peligrosos (SeImpersonate)
- ✅ Explotar servicios mal configurados y AlwaysInstallElevated
- ✅ Pasar a SYSTEM con ataques potato
- ✅ Documentar una ruta de escalada en Windows

---

## 📚 Contenido

### 1. Teoría (3 h)

| Archivo | Tema | Duración |
| --- | --- | --- |
| [01-fundamentos-windows.md](1-teoria/01-fundamentos-windows.md) | Fundamentos de la escalada en Windows | 45 min |
| [02-servicios-config.md](1-teoria/02-servicios-config.md) | Servicios y configuración insegura | 45 min |
| [03-tokens-uac.md](1-teoria/03-tokens-uac.md) | Token impersonation, potato y UAC | 45 min |
| [04-automatizacion-windows.md](1-teoria/04-automatizacion-windows.md) | Automatización y metodología | 45 min |

### 2. Ejercicios (3,8 h)

| Archivo | Práctica | Duración |
| --- | --- | --- |
| [01-enumeracion-windows.md](2-ejercicios/01-enumeracion-windows.md) | Enumeración de Windows | 55 min |
| [02-servicios.md](2-ejercicios/02-servicios.md) | Servicios y configuración | 60 min |
| [03-tokens-credenciales.md](2-ejercicios/03-tokens-credenciales.md) | Tokens, potato y credenciales | 60 min |
| [04-cadena-system.md](2-ejercicios/04-cadena-system.md) | Cadena completa a SYSTEM | 55 min |

### 3. Proyecto (3,5 h)

| Archivo | Descripción |
| --- | --- |
| [proyecto-privesc-windows.md](3-proyecto/proyecto-privesc-windows.md) | Escalada de usuario a SYSTEM en Windows con informe de la ruta |

### 4. Recursos y glosario

- [📖 Lecturas](4-recursos/01-lecturas.md)
- [📺 Documentación oficial](4-recursos/02-videos.md)
- [🛠️ Herramientas](4-recursos/03-herramientas.md)
- [📓 Glosario](5-glosario/glosario-privesc-windows.md): de aquí salen las preguntas del quiz de la siguiente clase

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

- ✅ Semana 16 (Escalada en Linux) completada
- ✅ Kali con impacket; winPEAS, PowerUp, PrintSpoofer a mano
- ✅ Una sala de Windows PrivEsc o VM Windows propia

---

## ⚠️ Nota ética y legal

La escalada en Windows se practica solo en tus VMs o salas autorizadas. Herramientas como winPEAS, mimikatz y los ataques potato son detectadas por los antivirus y EDR: en laboratorio da igual, pero en un pentest real su uso se acuerda y se documenta. Prefiere vectores de configuración y tokens antes que exploits de parches faltantes. Las credenciales volcadas son datos sensibles: protégelas y destrúyelas al terminar. Escalar en un sistema ajeno sin autorización escrita es delito grave (Ley 1273 de 2009).

---

## 🔗 Navegación

| ← Anterior | Siguiente → |
| --- | --- |
| [Semana 16: Escalada de Privilegios en Linux](../semana-16/README.md) | [Semana 18: Active Directory I](../semana-18/README.md) |

<p align="center"><em>Semana 17 de 24 • Escalada de Privilegios en Windows</em></p>
