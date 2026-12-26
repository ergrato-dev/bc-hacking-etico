# Copilot Instructions - Bootcamp Hacking Ético

## 🎯 Contexto del Proyecto

Este es un **Bootcamp de Hacking Ético** de 16 semanas, diseñado para llevar a los estudiantes de nivel cero a un nivel intermedio en ciberseguridad ofensiva, con una dedicación de 4 horas semanales.

## 📚 Estructura del Bootcamp

| Fase             | Semanas | Contenido                                     |
| ---------------- | ------- | --------------------------------------------- |
| Fundamentos      | 1-4     | Redes, Linux, protocolos TCP/IP, terminología |
| Reconocimiento   | 5-6     | OSINT, footprinting, enumeración              |
| Escaneo          | 7-8     | Nmap, Nessus, análisis de vulnerabilidades    |
| Explotación      | 9-11    | Metasploit, exploits, escalada de privilegios |
| Web Hacking      | 12-14   | OWASP Top 10, SQLi, XSS, Burp Suite           |
| Post-Explotación | 15      | Persistencia, pivoting                        |
| Reporting        | 16      | Documentación, aspectos legales               |

## 🛠️ Instrucciones para Copilot

### Idioma

- Responder siempre en **español**
- Usar terminología técnica en inglés cuando sea estándar (exploit, payload, shell, etc.)

### Estilo de Código

- Comentarios explicativos en español
- Scripts con headers descriptivos
- Incluir advertencias éticas y legales en scripts de hacking
- **Nomenclatura técnica**: Siempre en inglés (variables, funciones, clases)
- **Explicaciones**: Siempre en español

### Documentación de Código (Obligatorio)

Todo el código debe estar ampliamente documentado respondiendo:

1. **¿Por qué?** (Why?) - La razón de existir de ese código
2. **¿Para qué?** (What for?) - El objetivo que cumple
3. **¿Qué impacto tiene?** (Impact?) - Consecuencias de su ejecución

```python
# Ejemplo de documentación:
# WHY: Necesitamos validar que el puerto esté abierto antes de intentar conectar
# WHAT FOR: Evitar timeouts innecesarios y reducir el ruido en la red
# IMPACT: Reduce el tiempo de escaneo en un 60% y evita detección por IDS
def check_port_status(target_ip, port):
    """
    Verifica si un puerto específico está abierto en el host objetivo.

    ¿Por qué? Los escaneos ciegos generan mucho tráfico detectable.
    ¿Para qué? Optimizar el reconocimiento antes de la explotación.
    ¿Impacto? Menos ruido = menor probabilidad de ser detectado.
    """
    pass
```

### Conventional Commits (Git)

Usar **Conventional Commits** en inglés con extensión explicativa:

```
<type>(<scope>): <description>

[WHAT] Qué se hizo exactamente
[FOR] Para qué se hizo (objetivo)
[IMPACT] Qué impacto tiene el cambio
```

**Tipos permitidos:**

- `feat`: Nueva funcionalidad
- `fix`: Corrección de errores
- `docs`: Documentación
- `style`: Formato (no afecta lógica)
- `refactor`: Refactorización
- `test`: Pruebas
- `chore`: Tareas de mantenimiento

**Ejemplo de commit:**

```
feat(week-05): add OSINT reconnaissance script

[WHAT] Script para recolectar información pública de dominios
[FOR] Automatizar la fase de reconocimiento pasivo
[IMPACT] Reduce tiempo de footprinting de 2h a 15min
```

### Auto-commit (Cron cada 5 minutos)

El proyecto usa auto-commits automáticos cada 5 minutos para no perder progreso:

```bash
# Crontab entry (solo para desarrollo local)
*/5 * * * * cd /path/to/bc-hacking-etico && git add -A && git commit -m "chore(auto): work in progress snapshot" --allow-empty-message 2>/dev/null || true
```

### Formato de Contenido

- Usar Markdown para documentación
- Incluir ejemplos prácticos en cada tema
- Agregar referencias a herramientas y recursos

### Estructura de Archivos

```
bootcamp/
├── semana-XX/
│   ├── README.md          # Índice y resumen de la semana
│   ├── 0-assets/          # Imágenes y recursos gráficos
│   ├── 1-teoria/          # Contenido teórico
│   ├── 2-ejercicios/      # Prácticas guiadas
│   ├── 3-proyecto/        # Proyecto práctico de la semana
│   ├── 4-recursos/        # Material adicional y referencias
│   └── 5-glosario/        # Términos y definiciones
```

### Especificaciones de Assets (0-assets/)

- **Formato**: SVG exclusivamente
- **Tema**: Dark mode (fondos oscuros, elementos claros)
- **Colores**: Sin degradados, colores sólidos
- **Tipografía**: Fuentes sans-serif (sin serifas)
- **Estilo**: Minimalista, iconos planos
- **Nomenclatura**: `nombre-descriptivo.svg` (kebab-case)

### Herramientas Principales

- **Kali Linux** como sistema operativo principal
- **VirtualBox/VMware** para laboratorios
- **Hack The Box / TryHackMe** para prácticas
- **Burp Suite** para web hacking
- **Metasploit** para explotación

### Buenas Prácticas

1. Siempre incluir disclaimers éticos
2. Usar entornos controlados (VMs, labs)
3. Documentar cada paso de los ejercicios
4. Incluir comandos con explicaciones
5. Proporcionar alternativas de herramientas

### Ejemplo de Header para Scripts

```bash
#!/bin/bash
#====================================
# Bootcamp Hacking Ético - Semana XX
# Ejercicio: [Nombre del ejercicio]
# Descripción: [Breve descripción]
#
# ⚠️ ADVERTENCIA: Solo para uso educativo
# en entornos autorizados y controlados.
#====================================
```

### Ejemplo de Header para Scripts Python

```python
#!/usr/bin/env python3
"""
Bootcamp Hacking Ético - Semana XX
Ejercicio: [Nombre del ejercicio]

Descripción:
    [Breve descripción del script]

Uso:
    python3 script.py [argumentos]

⚠️ ADVERTENCIA: Solo para uso educativo
en entornos autorizados y controlados.
"""
```

## ⚠️ Consideraciones Éticas

- Todo el contenido es **exclusivamente educativo**
- Las técnicas solo deben usarse en **entornos autorizados**
- Promover siempre el **hacking ético y responsable**
- Incluir referencias a la **legalidad** de cada país
- Enfatizar la importancia del **consentimiento escrito**

## 🔗 Recursos de Referencia

- [OWASP](https://owasp.org/)
- [Hack The Box](https://www.hackthebox.com/)
- [TryHackMe](https://tryhackme.com/)
- [PortSwigger Web Security Academy](https://portswigger.net/web-security)
- [MITRE ATT&CK](https://attack.mitre.org/)

<!-- uso-ia:inicio -->
## Uso de IA e integridad académica

- Toda semana nueva lleva el aviso de uso de IA en el proyecto y en la rúbrica, antes del primer `##`.
  Copia el bloque `uso-ia` de una semana existente y ajusta los enlaces.
- La norma está en `docs/uso-de-ia.md`. No la contradigas en enunciados ni rúbricas.
<!-- uso-ia:fin -->
