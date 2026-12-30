# 👑 Semana 19: Active Directory II

<img src="0-assets/01-roasting.svg" alt="Ataques de roasting" width="100%">

## Fase: Ataque a Dominios (Semana 19)

---

## 🎯 Objetivos

Al finalizar esta semana, serás capaz de:

- ✅ Ejecutar Kerberoasting y AS-REP roasting
- ✅ Moverse lateralmente con pass-the-hash y pass-the-ticket
- ✅ Dominar el dominio con DCSync y Golden Ticket
- ✅ Demostrar el compromiso con ética, sin persistencia real
- ✅ Defender AD por capas y escribir el informe

---

## 📚 Contenido

### 1. Teoría (3 h)

| Archivo | Tema | Duración |
| --- | --- | --- |
| [01-roasting.md](1-teoria/01-roasting.md) | Kerberoasting y AS-REP roasting | 45 min |
| [02-movimiento-lateral.md](1-teoria/02-movimiento-lateral.md) | Movimiento lateral | 45 min |
| [03-dominar-dominio.md](1-teoria/03-dominar-dominio.md) | Dominar el dominio | 45 min |
| [04-defensa-reporte.md](1-teoria/04-defensa-reporte.md) | Defensa de AD y reporte | 45 min |

### 2. Ejercicios (3,8 h)

| Archivo | Práctica | Duración |
| --- | --- | --- |
| [01-roasting.md](2-ejercicios/01-roasting.md) | Kerberoasting y AS-REP | 60 min |
| [02-movimiento-lateral.md](2-ejercicios/02-movimiento-lateral.md) | Movimiento lateral | 60 min |
| [03-dcsync-golden.md](2-ejercicios/03-dcsync-golden.md) | DCSync y Golden Ticket | 55 min |
| [04-defensa-informe.md](2-ejercicios/04-defensa-informe.md) | Defensa e informe de AD | 50 min |

### 3. Proyecto (3,5 h)

| Archivo | Descripción |
| --- | --- |
| [proyecto-pentest-ad.md](3-proyecto/proyecto-pentest-ad.md) | Pentest completo de AD: cadena de ataque a Domain Admin con informe profesional |

### 4. Recursos y glosario

- [📖 Lecturas](4-recursos/01-lecturas.md)
- [📺 Documentación oficial](4-recursos/02-videos.md)
- [🛠️ Herramientas](4-recursos/03-herramientas.md)
- [📓 Glosario](5-glosario/glosario-ad-ataques.md): de aquí salen las preguntas del quiz de la siguiente clase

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

- ✅ Semana 18 (Active Directory I) completada
- ✅ Kali con impacket, NetExec, evil-winrm, hashcat
- ✅ El laboratorio AD de la semana 18

---

## ⚠️ Nota ética y legal

Los ataques a AD se ejecutan solo en laboratorios autorizados, nunca en un dominio real sin contrato. Demuestra el compromiso del dominio (una captura con el hash de krbtgt o acceso al DC); no dejes persistencia real, ni cuentas ocultas, ni Golden Tickets vivos. Las credenciales y hashes son datos sensibles: protégelos y destrúyelos al terminar. Tu informe debe permitir al cliente cortar la ruta crítica, no solo lucirla. Comprometer un dominio ajeno sin autorización escrita es delito grave (Ley 1273 de 2009), con penas agravadas.

---

## 🔗 Navegación

| ← Anterior | Siguiente → |
| --- | --- |
| [Semana 18: Active Directory I](../semana-18/README.md) | [Semana 20: Post-Explotación](../semana-20/README.md) |

<p align="center"><em>Semana 19 de 24 • Active Directory II</em></p>
