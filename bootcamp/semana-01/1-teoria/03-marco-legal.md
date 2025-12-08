# ⚖️ Marco Legal del Hacking Ético

<p align="center">
  <img src="../0-assets/05-documento-autorizacion.svg" alt="Documento de Autorización" width="100%">
</p>

## Introducción

Conocer el marco legal es **fundamental** antes de realizar cualquier actividad de hacking. La línea entre lo legal e ilegal puede ser muy delgada, y las consecuencias de cruzarla pueden ser severas.

> **WHY:** La ignorancia de la ley no exime de su cumplimiento.  
> **WHAT FOR:** Protegerte legalmente y actuar de forma profesional.  
> **IMPACT:** Evitar consecuencias penales y civiles graves.

---

## 🚨 Regla de Oro

```
┌─────────────────────────────────────────────────────────────────┐
│                                                                 │
│   🔒 SIN AUTORIZACIÓN ESCRITA = ILEGAL                         │
│                                                                 │
│   No importa tu intención, sin permiso explícito               │
│   cualquier acceso no autorizado es un DELITO.                 │
│                                                                 │
└─────────────────────────────────────────────────────────────────┘
```

---

## 📋 Documento de Autorización

Antes de cualquier pentest, necesitas un **contrato** o **acuerdo** que incluya:

### Elementos Esenciales

| Elemento                    | Descripción                                |
| --------------------------- | ------------------------------------------ |
| **Alcance (Scope)**         | IPs, dominios, aplicaciones autorizadas    |
| **Exclusiones**             | Sistemas que NO deben tocarse              |
| **Ventana de tiempo**       | Fechas y horarios permitidos               |
| **Técnicas permitidas**     | Qué métodos se pueden usar                 |
| **Límites**                 | Hasta dónde se puede llegar                |
| **Contactos de emergencia** | A quién llamar si algo sale mal            |
| **Firmas**                  | De quien autoriza (con poder para hacerlo) |

### Ejemplo de Cláusula de Autorización

```
"[EMPRESA] autoriza expresamente a [PENTESTER/EMPRESA] a realizar
pruebas de seguridad sobre los sistemas listados en el Anexo A,
durante el período del [FECHA INICIO] al [FECHA FIN], utilizando
las metodologías descritas en el Anexo B.

Esta autorización incluye intentos de acceso no autorizado,
explotación de vulnerabilidades y escalada de privilegios,
siempre dentro del alcance definido.

Firmado: _________________ Fecha: _________
Cargo: ___________________ Empresa: _______"
```

---

## 🌍 Legislación por Países

### 🇪🇸 España

**Código Penal - Artículos 197-201 y 264**

| Delito                  | Artículo | Pena                     |
| ----------------------- | -------- | ------------------------ |
| Acceso no autorizado    | 197 bis  | 6 meses - 2 años prisión |
| Interceptación de datos | 197.1    | 1 - 4 años prisión       |
| Daños informáticos      | 264      | 6 meses - 3 años prisión |
| Revelación de secretos  | 197.3    | 2 - 5 años prisión       |

**Ley Orgánica de Protección de Datos (LOPD/RGPD)**

- Multas hasta 20 millones de euros o 4% facturación global

---

### 🇲🇽 México

**Código Penal Federal - Artículos 211 bis 1-7**

| Delito                            | Pena                     |
| --------------------------------- | ------------------------ |
| Acceso ilícito a sistemas         | 6 meses - 2 años prisión |
| Modificación/destrucción de datos | 1 - 4 años prisión       |
| Conocer/copiar información        | 3 meses - 1 año prisión  |
| Afectar sistemas del Estado       | Penas aumentan 50%       |

---

### 🇦🇷 Argentina

**Ley 26.388 - Delitos Informáticos**

| Delito                      | Pena                      |
| --------------------------- | ------------------------- |
| Acceso ilegítimo a sistemas | 15 días - 6 meses prisión |
| Acceso a datos personales   | 1 mes - 2 años prisión    |
| Daño informático            | 15 días - 1 año prisión   |
| Fraude informático          | 1 mes - 6 años prisión    |

---

### 🇨🇴 Colombia

**Ley 1273 de 2009 - Delitos Informáticos**

| Delito                    | Pena                  |
| ------------------------- | --------------------- |
| Acceso abusivo a sistema  | 48 - 96 meses prisión |
| Obstaculización ilegítima | 48 - 96 meses prisión |
| Interceptación de datos   | 36 - 72 meses prisión |
| Daño informático          | 48 - 96 meses prisión |

---

### 🇨🇱 Chile

**Ley 19.223 - Delitos Informáticos**

| Delito                | Pena                      |
| --------------------- | ------------------------- |
| Sabotaje informático  | 541 días - 5 años prisión |
| Espionaje informático | 541 días - 5 años prisión |
| Alteración de datos   | 541 días - 5 años prisión |

---

### 🇺🇸 Estados Unidos

**Computer Fraud and Abuse Act (CFAA)**

| Delito                      | Pena                  |
| --------------------------- | --------------------- |
| Primer acceso no autorizado | Hasta 1 año prisión   |
| Reincidencia                | Hasta 10 años prisión |
| Con intención de fraude     | Hasta 5 años prisión  |
| Daño a sistemas protegidos  | Hasta 20 años prisión |

> ⚠️ **Nota:** USA tiene jurisdicción extraterritorial. Atacar sistemas estadounidenses desde otro país puede resultar en extradición.

---

## 🔐 Regulaciones y Estándares

### Normativas Relevantes

| Regulación    | Alcance                 | Requisitos de Seguridad         |
| ------------- | ----------------------- | ------------------------------- |
| **GDPR**      | Europa/Global           | Protección de datos personales  |
| **PCI-DSS**   | Industria de pagos      | Seguridad en transacciones      |
| **HIPAA**     | Salud (USA)             | Protección de datos médicos     |
| **SOX**       | Empresas públicas (USA) | Controles financieros           |
| **ISO 27001** | Global                  | Sistema de gestión de seguridad |

---

## 📝 Tipos de Acuerdos Legales

### 1. NDA (Non-Disclosure Agreement)

```
Acuerdo de confidencialidad que protege la información
sensible descubierta durante el pentest.
```

**Incluye:**

- Qué información es confidencial
- Duración de la confidencialidad
- Excepciones (orden judicial, etc.)
- Penalizaciones por incumplimiento

### 2. MSA (Master Service Agreement)

```
Contrato marco que define la relación general entre
el pentester/empresa y el cliente.
```

### 3. SOW (Statement of Work)

```
Documento específico que detalla el alcance, entregables,
cronograma y costos de cada proyecto.
```

### 4. ROE (Rules of Engagement)

```
Reglas específicas de cómo se realizará el pentest,
qué está permitido y qué no.
```

---

## ⚠️ Casos Reales de Consecuencias Legales

### Caso 1: Marcus Hutchins (MalwareTech)

- **Contexto:** Detuvo WannaCry, pero fue arrestado por malware previo
- **Cargo:** Crear y vender troyano bancario (Kronos)
- **Consecuencia:** Declarado culpable, liberado con supervisión

### Caso 2: Aaron Swartz

- **Contexto:** Descargó artículos académicos de JSTOR
- **Cargo:** Fraude electrónico (CFAA)
- **Consecuencia:** Enfrentaba 35 años de prisión

### Caso 3: Kevin Mitnick

- **Contexto:** Múltiples intrusiones en los 90s
- **Cargo:** Fraude electrónico y otros
- **Consecuencia:** 5 años de prisión

---

## ✅ Mejores Prácticas Legales

### Antes del Pentest

1. ✅ Obtener autorización **escrita** y **firmada**
2. ✅ Verificar que quien firma tiene **autoridad** para hacerlo
3. ✅ Definir **alcance claro** y por escrito
4. ✅ Establecer **canales de comunicación**
5. ✅ Acordar **manejo de hallazgos críticos**

### Durante el Pentest

1. ✅ Documentar **todo** lo que haces
2. ✅ Mantener **logs** con timestamps
3. ✅ No exceder el **alcance acordado**
4. ✅ Comunicar **inmediatamente** hallazgos críticos
5. ✅ Tener cuidado con **datos de terceros**

### Después del Pentest

1. ✅ Entregar informe **confidencial**
2. ✅ Eliminar datos sensibles de forma **segura**
3. ✅ Mantener **registros** por el tiempo acordado
4. ✅ No divulgar información sin **permiso**

---

## 🎓 Ejercicio de Reflexión

Analiza los siguientes escenarios:

1. Tu cliente te pide que pruebes un servidor que no es suyo, pero "tiene permiso verbal". ¿Qué haces?

2. Durante un pentest autorizado, encuentras evidencia de que un empleado está robando datos. ¿Cómo procedes?

3. Descubres una vulnerabilidad crítica en una empresa que no es tu cliente. ¿Qué opciones tienes?

---

## 📚 Referencias

- Convenio de Budapest sobre Ciberdelincuencia (2001)
- Computer Fraud and Abuse Act (CFAA) - USA
- Directiva NIS2 - Unión Europea
- NIST Cybersecurity Framework

---

<p align="center">
  <a href="02-tipos-de-hackers.md">← Anterior</a> |
  <a href="04-metodologias-pentest.md">Siguiente: Metodologías →</a>
</p>
