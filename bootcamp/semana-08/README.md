# 🕸️ Semana 08: Web Hacking I

<img src="0-assets/01-burp-proxy.svg" alt="Burp como proxy" width="100%">

## Fase: Hacking Web (Semana 8 de 9)

---

## 🎯 Objetivos

Al finalizar esta semana, serás capaz de:

- ✅ Interceptar y manipular tráfico web con Burp Suite
- ✅ Detectar y explotar inyección SQL (A05:2025)
- ✅ Explotar XSS reflejado, almacenado y DOM (A05:2025)
- ✅ Atacar fallos de autenticación y de sesión (A07:2025)
- ✅ Redactar un informe de hallazgos con severidad CVSS

---

## 📚 Contenido

### 1. Teoría (3 h)

| Archivo | Tema | Duración |
| --- | --- | --- |
| [01-anatomia-web-burp.md](1-teoria/01-anatomia-web-burp.md) | Anatomía web y Burp Suite | 45 min |
| [02-inyeccion-sql.md](1-teoria/02-inyeccion-sql.md) | Inyección SQL | 50 min |
| [03-xss.md](1-teoria/03-xss.md) | Cross-Site Scripting (XSS) | 45 min |
| [04-fallos-autenticacion.md](1-teoria/04-fallos-autenticacion.md) | Fallos de autenticación | 40 min |

### 2. Ejercicios (3,8 h)

| Archivo | Práctica | Duración |
| --- | --- | --- |
| [01-burp-suite.md](2-ejercicios/01-burp-suite.md) | Configurar y usar Burp Suite | 55 min |
| [02-inyeccion-sql.md](2-ejercicios/02-inyeccion-sql.md) | Inyección SQL | 60 min |
| [03-xss.md](2-ejercicios/03-xss.md) | Cross-Site Scripting | 55 min |
| [04-ataque-login.md](2-ejercicios/04-ataque-login.md) | Ataque a la autenticación | 55 min |

### 3. Proyecto (3,5 h)

| Archivo | Descripción |
| --- | --- |
| [proyecto-informe-web.md](3-proyecto/proyecto-informe-web.md) | Informe de hallazgos web con evidencia, CVSS y remediación |

### 4. Recursos y glosario

- [📖 Lecturas](4-recursos/01-lecturas.md)
- [📺 Documentación oficial](4-recursos/02-videos.md)
- [🛠️ Herramientas](4-recursos/03-herramientas.md)
- [📓 Glosario](5-glosario/glosario-web.md): de aquí salen las preguntas del quiz de la siguiente clase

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

- ✅ Semana 07 (Nmap) completada
- ✅ Kali con Burp Suite, sqlmap, hydra
- ✅ Docker para Juice Shop/DVWA; cuenta en PortSwigger Academy

---

## ⚠️ Nota ética y legal

Las técnicas de esta semana explotan aplicaciones reales y pueden extraer datos, robar sesiones o bloquear cuentas. Practica únicamente contra aplicaciones vulnerables que tú levantes (Juice Shop, DVWA), laboratorios de PortSwigger Academy o salas autorizadas. Una prueba de concepto demuestra el fallo sin causar daño: no destruyas datos ni robes sesiones reales. Probar una web ajena sin autorización escrita es acceso abusivo (Ley 1273 de 2009), aunque la encuentres vulnerable.

---

## 🔗 Navegación

| ← Anterior | Siguiente → |
| --- | --- |
| [Semana 07: Nmap y Escaneo de Puertos](../semana-07/README.md) | [Semana 09: Web Hacking II](../semana-09/README.md) |

<p align="center"><em>Semana 08 de 24 • Web Hacking I</em></p>
