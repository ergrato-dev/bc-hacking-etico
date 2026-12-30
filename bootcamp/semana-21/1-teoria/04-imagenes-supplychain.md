# 📦 Imágenes y cadena de suministro

<img src="../0-assets/04-supplychain.svg" alt="Cadena de suministro de contenedores" width="100%">

---

## 🎯 Objetivos de aprendizaje

- Escanear imágenes de contenedor en busca de vulnerabilidades
- Encontrar secretos en las capas de una imagen
- Entender los riesgos de la cadena de suministro
- Conectar con CVE y hardening

---

## 📚 La imagen como superficie

Una imagen de contenedor es un paquete de software: puede traer **vulnerabilidades** (en la base o la app) y **secretos** olvidados. Escanearla es parte del pentest moderno y del DevSecOps.

---

## 🔍 Escanear imágenes

| Herramienta | Qué hace |
| --- | --- |
| **Trivy** | Escanea CVE en imágenes, IaC y repos |
| **Grype** | Escáner de vulnerabilidades de imágenes |
| **Docker Scout** | Análisis de imágenes de Docker |

```bash
# Escanear una imagen
trivy image nginx:1.27.3
# Buscar vulnerabilidades críticas
trivy image --severity CRITICAL,HIGH miapp:1.0
```

Esto conecta con CVE/CVSS (semana 12): una imagen con una base antigua arrastra decenas de vulnerabilidades conocidas.

---

## 🕵️ Secretos en las capas

Las imágenes se construyen por **capas**. Un secreto añadido y «borrado» en una capa posterior **sigue** en la capa anterior:

```bash
# Inspeccionar el historial y las capas
docker history miapp:1.0
dive miapp:1.0        # explorar capa por capa
# Buscar secretos
trivy image --scanners secret miapp:1.0
```

Nunca metas claves en un Dockerfile con `ENV` o `COPY`: quedan en la imagen para siempre.

---

## 🔗 Riesgos de la cadena de suministro

Conecta con la semana 12 (cadena de suministro):

| Riesgo | Ejemplo |
| --- | --- |
| **Imagen base comprometida** | Una base popular con malware |
| **Dependencia maliciosa** | Un paquete comprometido en la app |
| **Registro no confiable** | Imágenes de origen dudoso |
| **Sin verificación** | Imágenes sin firmar |

> 💡 Regla (de las reglas de este bootcamp): **nunca `:latest`**. Fija una versión exacta y con antigüedad suficiente; una etiqueta móvil puede traer hoy algo que ayer era seguro.

---

## 🛡️ Imágenes seguras

- Base **mínima** (alpine, distroless) y **fijada** por versión/digest.
- **Sin secretos** en la imagen (usar secretos en ejecución).
- Usuario **no root** en el contenedor.
- **Escanear** en el pipeline (Trivy/Grype).
- Imágenes **firmadas** y de registros confiables.

---

## 🔗 Cierre

```
21 Contenedores y nube → superficie moderna
22 Aplicaciones con LLM → la superficie más nueva
23 Reporte → comunicar todo el pentest
24 Pentest integrador → juntarlo todo
```

---

## ✅ Comprueba que entendiste

1. ¿Por qué un secreto «borrado» puede seguir en una imagen?
2. ¿Cómo conecta el escaneo de imágenes con CVE/CVSS (semana 12)?
3. ¿Por qué la regla «nunca `:latest`» protege la cadena de suministro?

[← Seguridad en la nube](03-seguridad-nube.md) · [Ejercicios →](../2-ejercicios/01-enumerar-contenedores.md)