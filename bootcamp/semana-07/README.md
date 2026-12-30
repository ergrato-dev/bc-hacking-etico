# 🎯 Semana 07: Nmap y Escaneo de Puertos

<img src="0-assets/01-estados-puertos.svg" alt="Estados de puertos" width="100%">

## Fase: Escaneo de Redes (Semana 7)

---

## 🎯 Objetivos

Al finalizar esta semana, serás capaz de:

- ✅ Entender los estados de los puertos y el handshake TCP
- ✅ Escanear puertos con las técnicas de nmap (SYN, TCP, UDP)
- ✅ Detectar versiones de servicios y sistema operativo
- ✅ Automatizar enumeración y detección con NSE
- ✅ Producir un mapa de servicios con vulnerabilidades potenciales

---

## 📚 Contenido

### 1. Teoría (3 h)

| Archivo | Tema | Duración |
| --- | --- | --- |
| [01-fundamentos-escaneo.md](1-teoria/01-fundamentos-escaneo.md) | Fundamentos del escaneo de puertos | 45 min |
| [02-escaneo-con-nmap.md](1-teoria/02-escaneo-con-nmap.md) | Escaneo con nmap | 45 min |
| [03-deteccion-servicios.md](1-teoria/03-deteccion-servicios.md) | Detección de servicios y SO | 45 min |
| [04-nse-scripts.md](1-teoria/04-nse-scripts.md) | Nmap Scripting Engine (NSE) | 45 min |

### 2. Ejercicios (3,7 h)

| Archivo | Práctica | Duración |
| --- | --- | --- |
| [01-escaneo-basico.md](2-ejercicios/01-escaneo-basico.md) | Escaneo básico y estados | 50 min |
| [02-deteccion-versiones.md](2-ejercicios/02-deteccion-versiones.md) | Detección de versiones y SO | 55 min |
| [03-scripts-nse.md](2-ejercicios/03-scripts-nse.md) | Nmap Scripting Engine | 60 min |
| [04-escaneo-completo.md](2-ejercicios/04-escaneo-completo.md) | Escaneo completo y documentación | 55 min |

### 3. Proyecto (3,5 h)

| Archivo | Descripción |
| --- | --- |
| [proyecto-mapa-servicios.md](3-proyecto/proyecto-mapa-servicios.md) | Mapa de servicios con versiones y vulnerabilidades potenciales |

### 4. Recursos y glosario

- [📖 Lecturas](4-recursos/01-lecturas.md)
- [📺 Documentación oficial](4-recursos/02-videos.md)
- [🛠️ Herramientas](4-recursos/03-herramientas.md)
- [📓 Glosario](5-glosario/glosario-nmap.md): de aquí salen las preguntas del quiz de la siguiente clase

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

- ✅ Semana 06 (Enumeración activa) completada
- ✅ Kali con nmap y searchsploit
- ✅ Una VM vulnerable local (Metasploitable 2 recomendada)

---

## ⚠️ Nota ética y legal

El escaneo de puertos envía paquetes al objetivo y exige autorización escrita. Practica contra scanme.nmap.org (autorizado por Nmap, sin saturarlo), tus VMs de laboratorio o salas autorizadas. Nunca ejecutes scripts NSE de las categorías dos o exploit fuera de un laboratorio: pueden tumbar el servicio. Una versión detectada indica una vulnerabilidad potencial, no confirmada: afirmarla sin verificar es un error de informe. Escanear infraestructura ajena sin permiso es delito (Ley 1273 de 2009).

---

## 🔗 Navegación

| ← Anterior | Siguiente → |
| --- | --- |
| [Semana 06: Enumeración Activa](../semana-06/README.md) | [Semana 08: Web Hacking I](../semana-08/README.md) |

<p align="center"><em>Semana 07 de 24 • Nmap y Escaneo de Puertos</em></p>
