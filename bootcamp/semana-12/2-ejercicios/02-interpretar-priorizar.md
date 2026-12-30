# 🏋️ Ejercicio 02: Interpretar y priorizar

**Tiempo:** 55 min · **Blanco:** reporte del ejercicio 01

---

## 🎯 Objetivo

Convertir un reporte crudo en una lista priorizada por riesgo real.

## Paso 1: Lee el plugin output

Elige tres hallazgos «High/Critical» y abre su detalle.

**Responde:**
- ¿Qué evidencia (plugin output) da el escáner de cada uno?

## Paso 2: Cruza con KEV y EPSS

Para cada CVE, consulta:

```
KEV (CISA): https://www.cisa.gov/known-exploited-vulnerabilities-catalog
EPSS:       https://www.first.org/epss/
NVD:        https://nvd.nist.gov/vuln/detail/CVE-XXXX-XXXXX
```

**Responde:**
- ¿Alguna está en el catálogo KEV (se explota activamente)?
- ¿Cuál tiene el EPSS más alto?

## Paso 3: Agrupa por causa

**Responde:**
- ¿Cuántos hallazgos comparten causa (misma versión sin parchear, mismo servicio)? ¿Un parche cierra varios?

## Paso 4: Prioriza

Ordena tus hallazgos con: severidad × explotabilidad (KEV/EPSS) × exposición.

**Responde:**
- ¿Cambió el orden respecto a ordenar solo por CVSS? ¿Por qué?

## Paso 5: Tabla de prioridad

Crea `prioridad.md`: CVE · servicio · CVSS · ¿KEV? · EPSS · prioridad (1-3) · justificación.

---

## ✅ Al terminar

- [ ] Leí el plugin output de varios hallazgos
- [ ] Crucé con KEV y EPSS
- [ ] Prioricé por riesgo real, no solo por CVSS

[← Escaneo](01-escaneo-vuln.md) · [Siguiente: Verificar →](03-verificar-falsos-positivos.md)