# 🔑 Semana 15: Ataques a Credenciales

<img src="0-assets/01-hashes.svg" alt="Hashes de contraseñas" width="100%">

## Fase: Post-Explotación y Movimiento (Semana 15)

---

## 🎯 Objetivos

Al finalizar esta semana, serás capaz de:

- ✅ Entender hashes, salt y dónde viven las credenciales
- ✅ Crackear offline con John y hashcat (wordlist, reglas, máscara)
- ✅ Atacar credenciales en línea: fuerza bruta y spraying
- ✅ Robar y reutilizar credenciales (pass-the-hash, Responder)
- ✅ Entregar una evaluación de credenciales con recomendaciones

---

## 📚 Contenido

### 1. Teoría (3 h)

| Archivo | Tema | Duración |
| --- | --- | --- |
| [01-hashes-credenciales.md](1-teoria/01-hashes-credenciales.md) | Hashes y dónde viven las credenciales | 45 min |
| [02-cracking-offline.md](1-teoria/02-cracking-offline.md) | Cracking offline: John y hashcat | 45 min |
| [03-ataques-online.md](1-teoria/03-ataques-online.md) | Ataques de credenciales en línea | 45 min |
| [04-robo-reutilizacion.md](1-teoria/04-robo-reutilizacion.md) | Robo y reutilización | 45 min |

### 2. Ejercicios (3,7 h)

| Archivo | Práctica | Duración |
| --- | --- | --- |
| [01-cracking.md](2-ejercicios/01-cracking.md) | Crackear hashes | 60 min |
| [02-ataques-online.md](2-ejercicios/02-ataques-online.md) | Ataques online | 55 min |
| [03-wordlists.md](2-ejercicios/03-wordlists.md) | Wordlists dirigidas | 50 min |
| [04-robo-reutilizacion.md](2-ejercicios/04-robo-reutilizacion.md) | Volcado y reutilización | 55 min |

### 3. Proyecto (3,5 h)

| Archivo | Descripción |
| --- | --- |
| [proyecto-ataque-credenciales.md](3-proyecto/proyecto-ataque-credenciales.md) | Evaluación de ataques a credenciales con informe y recomendaciones |

### 4. Recursos y glosario

- [📖 Lecturas](4-recursos/01-lecturas.md)
- [📺 Documentación oficial](4-recursos/02-videos.md)
- [🛠️ Herramientas](4-recursos/03-herramientas.md)
- [📓 Glosario](5-glosario/glosario-credenciales.md): de aquí salen las preguntas del quiz de la siguiente clase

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

- ✅ Semana 14 (Explotación manual) completada
- ✅ Kali con hashcat, John, hydra, impacket, responder
- ✅ VMs de laboratorio (Metasploitable, Windows) o salas autorizadas

---

## ⚠️ Nota ética y legal

El cracking y el robo de credenciales se practican solo sobre hashes y servicios tuyos o de laboratorio. Crackear hashes ajenos o atacar logins de terceros sin autorización escrita es delito (Ley 1273 de 2009). El password spraying puede bloquear cuentas reales: acuerda el ritmo en un pentest. Las credenciales encontradas son datos sensibles: no las publiques, anonimízalas en el informe y destrúyelas al terminar. Herramientas como Mimikatz y Responder son potentes y muy vigiladas: úsalas con propósito y autorización, nunca contra redes ajenas.

---

## 🔗 Navegación

| ← Anterior | Siguiente → |
| --- | --- |
| [Semana 14: Explotación Manual](../semana-14/README.md) | [Semana 16: Escalada de Privilegios en Linux](../semana-16/README.md) |

<p align="center"><em>Semana 15 de 24 • Ataques a Credenciales</em></p>
