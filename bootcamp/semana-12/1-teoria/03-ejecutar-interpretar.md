# 📋 Ejecutar un escaneo e interpretar el reporte

<img src="../0-assets/03-reporte.svg" alt="Reporte de vulnerabilidades" width="100%">

---

## 🎯 Objetivos de aprendizaje

- Configurar un escaneo con criterio
- Leer e interpretar el reporte
- Priorizar los hallazgos
- Depurar falsos positivos

---

## 🔧 Configurar el escaneo

Antes de lanzar, decide:

- **Objetivo**: IP o rango **autorizado**.
- **Política/plantilla**: *Basic Network Scan*, *Web Application*, *Credentialed Patch Audit*...
- **Credenciales**: para un escaneo autenticado.
- **Intensidad**: cuidado con servicios frágiles; evita escaneos agresivos en producción sin avisar.

```
Nessus: New Scan → plantilla → Targets → (Credentials) → Launch
OpenVAS: Scans → Tasks → New Task → Target → Start
```

---

## 📊 Leer el reporte

Un reporte agrupa por **severidad** (Critical, High, Medium, Low, Info). Cada hallazgo trae:

- **Nombre** y **CVE** asociados.
- **CVSS** y descripción.
- **Plugin output**: la evidencia (qué vio el escáner).
- **Solución**: cómo remediar.

> 💡 No empieces por las «Critical» y ya. Lee el **plugin output**: ahí está la prueba, y a veces revela que es un falso positivo.

---

## 🎯 Del reporte a la prioridad

Transforma la lista cruda en un plan:

1. **Cruza con KEV y EPSS**: ¿alguna se explota ya?
2. **Agrupa por causa**: 50 hallazgos pueden ser «faltan parches de octubre». Un parche los cierra todos.
3. **Pondera exposición**: lo accesible desde internet primero.
4. **Marca lo verificable**: lo que confirmarás en la fase de explotación.

---

## 🧹 Depurar falsos positivos

El escáner se equivoca. Para cada hallazgo importante:

- ¿La versión está **parcheada con backports**? (Comprueba el changelog de la distro).
- ¿La configuración concreta **mitiga** el fallo?
- ¿Hay un **PoC** que lo confirme?

```bash
# Verificar con nmap NSE o un exploit controlado (semana 13-14)
nmap --script vuln -p <puerto> <objetivo>
searchsploit <producto> <version>
```

Un informe profesional dice qué se **confirmó** y qué quedó como **potencial**.

---

## 📝 El informe de análisis

El entregable no es la exportación del escáner, sino tu **análisis**: hallazgos priorizados, verificados cuando se pudo, con contexto de negocio y recomendaciones accionables.

---

## ✅ Comprueba que entendiste

1. ¿Por qué lees el *plugin output* y no solo la severidad?
2. ¿Cómo reduces 50 hallazgos a un plan corto?
3. ¿Qué diferencia un informe de análisis de una exportación del escáner?

[← Escáneres](02-escaneres.md) · [Siguiente: De la vulnerabilidad al exploit →](04-vuln-a-exploit.md)