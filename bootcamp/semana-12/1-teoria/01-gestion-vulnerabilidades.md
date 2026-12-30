# 📊 Gestión de vulnerabilidades: CVE, CVSS y prioridad

<img src="../0-assets/01-ciclo-vuln.svg" alt="Ciclo de gestión de vulnerabilidades" width="100%">

---

## 🎯 Objetivos de aprendizaje

- Entender el vocabulario: CVE, CWE, CVSS, EPSS, KEV
- Conocer el ciclo de gestión de vulnerabilidades
- Priorizar por riesgo real, no solo por puntaje
- Distinguir vulnerabilidad de explotabilidad

---

## 📚 El vocabulario

| Término | Qué es |
| --- | --- |
| **CVE** | Identificador único de una vulnerabilidad concreta (`CVE-2021-44228`) |
| **CWE** | Tipo de debilidad que la causa (`CWE-79` = XSS) |
| **CVSS** | Puntaje de severidad de 0 a 10 (técnico) |
| **EPSS** | Probabilidad (0-1) de que se explote en los próximos 30 días |
| **KEV** | Catálogo de CISA de CVE **explotados activamente** |
| **NVD** | Base de datos del NIST que detalla cada CVE |

> 🔗 Esto es la contraparte ofensiva de bc-cybersecurity semana 12 (CVE/CVSS y cadena de suministro). Allí gestionas; aquí buscas y explotas.

---

## 🧮 CVSS: útil pero incompleto

El **CVSS** (v4.0 es la versión actual) da un puntaje por métricas: vector de ataque, complejidad, privilegios, impacto. Clasifica:

| Puntaje | Severidad |
| --- | --- |
| 9.0-10.0 | Crítica |
| 7.0-8.9 | Alta |
| 4.0-6.9 | Media |
| 0.1-3.9 | Baja |

Pero el CVSS **no** dice si **tu** sistema es explotable ni si alguien lo está explotando. Por eso se combina con EPSS y KEV.

---

## 🎯 Priorizar bien

Mil vulnerabilidades «altas» no se parchean a la vez. Prioriza con tres preguntas:

1. **¿Está en KEV?** Si CISA dice que se explota activamente, va primero, aunque su CVSS no sea 10.
2. **¿EPSS alto?** Probabilidad real de explotación inminente.
3. **¿Expuesta y crítica para el negocio?** Una «media» en un servidor público importa más que una «crítica» en una máquina aislada.

```
Prioridad = Severidad (CVSS) × Explotabilidad (EPSS/KEV) × Exposición × Valor del activo
```

---

## 🔄 El ciclo de gestión

```
1. Descubrir   → inventario de activos (semanas 05-07)
2. Escanear    → escáner de vulnerabilidades (Nessus/OpenVAS)
3. Priorizar   → CVSS + EPSS + KEV + contexto
4. Verificar   → confirmar que es real (no falso positivo)
5. Remediar    → parchear, mitigar o aceptar el riesgo
6. Repetir     → es continuo, no un evento único
```

En un pentest, el pentester hace 1-4 y recomienda 5; la organización ejecuta la remediación.

---

## ⚠️ Vulnerabilidad ≠ explotabilidad

Un escáner dice «Apache 2.4.49, CVE-2021-41773». Pero:

- Puede estar **parcheado con backports** (la versión no cambia, el fallo sí se corrigió).
- La configuración concreta puede **no** ser vulnerable.
- Puede no haber **exploit** práctico.

Afirmar explotabilidad sin **verificar** es el error más común de un informe. El escáner **señala**; tú **confirmas**.

---

## ✅ Comprueba que entendiste

1. ¿Qué aporta KEV que el CVSS no?
2. ¿Por qué una vulnerabilidad «media» puede tener más prioridad que una «crítica»?
3. ¿Por qué una versión con un CVE puede no ser explotable?

[← Volver a la semana](../README.md) · [Siguiente: Escáneres de vulnerabilidades →](02-escaneres.md)