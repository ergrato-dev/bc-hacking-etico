# 🔌 Semana 11: Pruebas a APIs

<img src="0-assets/01-api-rest.svg" alt="API REST" width="100%">

## Fase: Hacking Web (Semana 11)

---

## 🎯 Objetivos

Al finalizar esta semana, serás capaz de:

- ✅ Descubrir y mapear la superficie de una API (REST y OpenAPI)
- ✅ Explotar BOLA, BFLA y mass assignment (API Top 10:2023)
- ✅ Analizar y atacar la autenticación y los tokens JWT
- ✅ Probar APIs GraphQL con introspección y batching
- ✅ Entregar un pentest de API mapeado al OWASP API Top 10

---

## 📚 Contenido

### 1. Teoría (3 h)

| Archivo | Tema | Duración |
| --- | --- | --- |
| [01-apis-superficie.md](1-teoria/01-apis-superficie.md) | APIs: superficie y descubrimiento | 45 min |
| [02-owasp-api-top10.md](1-teoria/02-owasp-api-top10.md) | OWASP API Security Top 10:2023 | 45 min |
| [03-autenticacion-jwt.md](1-teoria/03-autenticacion-jwt.md) | Autenticación en APIs y JWT | 45 min |
| [04-graphql-herramientas.md](1-teoria/04-graphql-herramientas.md) | GraphQL y herramientas | 45 min |

### 2. Ejercicios (3,8 h)

| Archivo | Práctica | Duración |
| --- | --- | --- |
| [01-descubrir-api.md](2-ejercicios/01-descubrir-api.md) | Descubrir y mapear una API | 55 min |
| [02-bola-bfla.md](2-ejercicios/02-bola-bfla.md) | BOLA, BFLA y mass assignment | 60 min |
| [03-jwt.md](2-ejercicios/03-jwt.md) | Autenticación y JWT | 55 min |
| [04-graphql.md](2-ejercicios/04-graphql.md) | GraphQL | 55 min |

### 3. Proyecto (3,5 h)

| Archivo | Descripción |
| --- | --- |
| [proyecto-pentest-api.md](3-proyecto/proyecto-pentest-api.md) | Pentest de una API mapeado al OWASP API Security Top 10:2023 |

### 4. Recursos y glosario

- [📖 Lecturas](4-recursos/01-lecturas.md)
- [📺 Documentación oficial](4-recursos/02-videos.md)
- [🛠️ Herramientas](4-recursos/03-herramientas.md)
- [📓 Glosario](5-glosario/glosario-apis.md): de aquí salen las preguntas del quiz de la siguiente clase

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

- ✅ Semana 10 (Burp avanzado) completada
- ✅ Burp con JWT Editor e InQL; Postman
- ✅ Docker para crAPI/VAmPI/DVGA

---

## ⚠️ Nota ética y legal

Las APIs exponen objetos e identificadores directamente: un BOLA puede dar acceso a los datos de miles de usuarios con una simple enumeración. Demuestra el acceso sin exfiltrar datos en masa. Practica únicamente contra APIs que tú levantes (crAPI, VAmPI, DVGA), la API de Juice Shop o laboratorios de PortSwigger Academy. Recuperar el secreto de un JWT permite falsificar cualquier identidad: úsalo solo en laboratorio. Probar una API ajena sin autorización escrita es acceso abusivo (Ley 1273 de 2009).

---

## 🔗 Navegación

| ← Anterior | Siguiente → |
| --- | --- |
| [Semana 10: Burp Suite Avanzado](../semana-10/README.md) | [Semana 12: Análisis de Vulnerabilidades](../semana-12/README.md) |

<p align="center"><em>Semana 11 de 24 • Pruebas a APIs</em></p>
