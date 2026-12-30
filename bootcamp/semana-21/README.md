# 🐳 Semana 21: Contenedores y Nube

<img src="0-assets/01-contenedores.svg" alt="Contenedores" width="100%">

## Fase: Operaciones Avanzadas (Semana 21)

---

## 🎯 Objetivos

Al finalizar esta semana, serás capaz de:

- ✅ Entender contenedores y su diferencia con las VM
- ✅ Escapar de contenedores mal configurados
- ✅ Reconocer errores de configuración en la nube
- ✅ Conectar SSRF con el robo de credenciales de metadatos
- ✅ Escanear imágenes por vulnerabilidades y secretos

---

## 📚 Contenido

### 1. Teoría (3 h)

| Archivo | Tema | Duración |
| --- | --- | --- |
| [01-fundamentos-contenedores.md](1-teoria/01-fundamentos-contenedores.md) | Contenedores: fundamentos | 45 min |
| [02-escape-contenedores.md](1-teoria/02-escape-contenedores.md) | Escape de contenedores | 45 min |
| [03-seguridad-nube.md](1-teoria/03-seguridad-nube.md) | Seguridad en la nube | 45 min |
| [04-imagenes-supplychain.md](1-teoria/04-imagenes-supplychain.md) | Imágenes y cadena de suministro | 45 min |

### 2. Ejercicios (3,7 h)

| Archivo | Práctica | Duración |
| --- | --- | --- |
| [01-enumerar-contenedores.md](2-ejercicios/01-enumerar-contenedores.md) | Enumerar contenedores | 55 min |
| [02-escape.md](2-ejercicios/02-escape.md) | Escape de un contenedor | 60 min |
| [03-nube.md](2-ejercicios/03-nube.md) | Configuración de nube | 55 min |
| [04-imagenes.md](2-ejercicios/04-imagenes.md) | Escanear imágenes | 50 min |

### 3. Proyecto (3,5 h)

| Archivo | Descripción |
| --- | --- |
| [proyecto-contenedores-nube.md](3-proyecto/proyecto-contenedores-nube.md) | Auditoría de contenedores y nube con informe de hallazgos |

### 4. Recursos y glosario

- [📖 Lecturas](4-recursos/01-lecturas.md)
- [📺 Documentación oficial](4-recursos/02-videos.md)
- [🛠️ Herramientas](4-recursos/03-herramientas.md)
- [📓 Glosario](5-glosario/glosario-contenedores-nube.md): de aquí salen las preguntas del quiz de la siguiente clase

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

- ✅ Semana 20 (Post-explotación) completada
- ✅ Docker en Kali; Trivy instalado (versión fijada)
- ✅ Opcional: una cuenta de nube de laboratorio o sala cloud

---

## ⚠️ Nota ética y legal

La seguridad de contenedores y nube se practica solo en entornos propios o autorizados. Para practicar un escape, monta tú la mala configuración en tu Docker; no la busques en infraestructura ajena. Usa solo tu cuenta de nube de laboratorio o salas autorizadas: auditar la nube de un tercero sin contrato es delito grave (Ley 1273 de 2009). Nunca uses ´:latest´; fija versiones con antigüedad suficiente y revisa CVE. Si encuentras secretos en imágenes o buckets, trátalos como datos sensibles: no los expongas en el informe.

---

## 🔗 Navegación

| ← Anterior | Siguiente → |
| --- | --- |
| [Semana 20: Post-Explotación](../semana-20/README.md) | [Semana 22: Aplicaciones con LLM](../semana-22/README.md) |

<p align="center"><em>Semana 21 de 24 • Contenedores y Nube</em></p>
