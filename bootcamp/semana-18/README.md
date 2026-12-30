# 🏛️ Semana 18: Active Directory I

<img src="0-assets/01-ad-estructura.svg" alt="Estructura de Active Directory" width="100%">

## Fase: Ataque a Dominios (Semana 18)

---

## 🎯 Objetivos

Al finalizar esta semana, serás capaz de:

- ✅ Entender qué es AD y por qué es el objetivo del pentest interno
- ✅ Conocer dominios, bosques, OU, DC y grupos clave
- ✅ Enumerar el dominio con y sin credenciales
- ✅ Usar BloodHound para hallar caminos a Domain Admin
- ✅ Entender el flujo de Kerberos y sus debilidades

---

## 📚 Contenido

### 1. Teoría (3 h)

| Archivo | Tema | Duración |
| --- | --- | --- |
| [01-fundamentos-ad.md](1-teoria/01-fundamentos-ad.md) | Fundamentos de Active Directory | 45 min |
| [02-enumeracion-ad.md](1-teoria/02-enumeracion-ad.md) | Enumeración de Active Directory | 45 min |
| [03-kerberos.md](1-teoria/03-kerberos.md) | Kerberos: cómo funciona | 45 min |
| [04-postura-defensiva.md](1-teoria/04-postura-defensiva.md) | Enumeración responsable y defensa | 45 min |

### 2. Ejercicios (3,7 h)

| Archivo | Práctica | Duración |
| --- | --- | --- |
| [01-fundamentos-ad.md](2-ejercicios/01-fundamentos-ad.md) | Primer contacto con AD | 50 min |
| [02-enumeracion.md](2-ejercicios/02-enumeracion.md) | Enumeración con y sin credenciales | 60 min |
| [03-bloodhound.md](2-ejercicios/03-bloodhound.md) | Caminos con BloodHound | 60 min |
| [04-kerberos.md](2-ejercicios/04-kerberos.md) | Entender Kerberos | 50 min |

### 3. Proyecto (3,5 h)

| Archivo | Descripción |
| --- | --- |
| [proyecto-enumeracion-ad.md](3-proyecto/proyecto-enumeracion-ad.md) | Enumeración de un dominio AD con BloodHound e informe de superficie de ataque |

### 4. Recursos y glosario

- [📖 Lecturas](4-recursos/01-lecturas.md)
- [📺 Documentación oficial](4-recursos/02-videos.md)
- [🛠️ Herramientas](4-recursos/03-herramientas.md)
- [📓 Glosario](5-glosario/glosario-ad.md): de aquí salen las preguntas del quiz de la siguiente clase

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

- ✅ Semana 17 (Escalada en Windows) completada
- ✅ Kali con NetExec, impacket, bloodhound-python; BloodHound CE
- ✅ Un laboratorio AD (TryHackMe/HackTheBox o propio)

---

## ⚠️ Nota ética y legal

La enumeración de AD se practica solo en laboratorios autorizados (salas o un dominio propio), nunca en un dominio corporativo real sin contrato. Enumerar no es invisible: genera eventos (4769, 4625) que un defensor ve; hazlo al ritmo acordado. Esta semana solo enumeras e identificas la superficie de ataque; los ataques se ejecutan en la semana 19. Documenta los caminos a Domain Admin para que el cliente los corrija. Comprometer un dominio ajeno sin autorización escrita es delito grave (Ley 1273 de 2009).

---

## 🔗 Navegación

| ← Anterior | Siguiente → |
| --- | --- |
| [Semana 17: Escalada de Privilegios en Windows](../semana-17/README.md) | [Semana 19: Active Directory II](../semana-19/README.md) |

<p align="center"><em>Semana 18 de 24 • Active Directory I</em></p>
