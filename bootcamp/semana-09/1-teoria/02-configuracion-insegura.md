# ⚙️ Configuración insegura

<img src="../0-assets/02-misconfig.svg" alt="Configuración insegura" width="100%">

---

## 🎯 Objetivos de aprendizaje

- Reconocer las configuraciones inseguras más comunes
- Encontrar credenciales por defecto y servicios expuestos
- Evaluar las cabeceras de seguridad
- Entender por qué la configuración es tan importante como el código

> 📍 En **OWASP Top 10:2025** es **A02:2025 - Security Misconfiguration**.

---

## 📚 El código seguro no basta

Una aplicación perfecta puede ser vulnerable por **cómo está desplegada**. La configuración insegura es de los riesgos más extendidos porque hay muchas piezas que afinar: servidor web, framework, base de datos, nube, contenedores.

---

## 🔑 Fallos típicos

| Fallo | Ejemplo | Riesgo |
| --- | --- | --- |
| **Credenciales por defecto** | `admin/admin`, `tomcat/tomcat` | Acceso directo |
| **Errores verbosos** | *stack trace* con rutas y versiones | Fuga de información |
| **Directory listing** | `/uploads/` muestra todos los archivos | Exposición de datos |
| **Servicios innecesarios** | panel de debug, consola H2, actuator | Superficie extra |
| **Métodos HTTP peligrosos** | PUT, DELETE, TRACE habilitados | Modificación no deseada |
| **Permisos excesivos** | bucket S3 público, BD sin firewall | Datos al descubierto |
| **Software sin parchear** | versión con CVE | Explotación conocida |

---

## 🔎 Cómo encontrarlas

```bash
# Paneles y archivos por defecto
nikto -h http://objetivo
curl -s http://objetivo/server-status        # Apache status expuesto
curl -s http://objetivo/.git/config          # repositorio expuesto

# Métodos HTTP permitidos
curl -s -X OPTIONS http://objetivo -i | grep -i allow
```

Credenciales por defecto: prueba las del producto detectado (semana 07). La base **SecLists/Passwords/Default-Credentials** las recopila.

---

## 🧱 Cabeceras de seguridad

Su ausencia es una *misconfiguration*. Revísalas:

```bash
curl -sI http://objetivo
```

| Cabecera | Protege contra |
| --- | --- |
| `Content-Security-Policy` | XSS, inyección de contenido |
| `Strict-Transport-Security` | Degradación a HTTP |
| `X-Content-Type-Options: nosniff` | *MIME sniffing* |
| `X-Frame-Options` | *Clickjacking* |

**securityheaders.com** evalúa un sitio público de un vistazo.

---

## 📂 Archivos que no deberían estar

- `.git/` expuesto → descargas todo el código fuente (`git-dumper`).
- `.env`, `config.php.bak`, `backup.zip` → credenciales y secretos.
- `/phpinfo.php` → configuración completa del servidor.

> 🔗 Esto enlaza con bc-cybersecurity semana 15 (secretos, contenedores, nube): aquí explotas la mala configuración que allí aprendiste a evitar.

---

## 🛡️ Defensas

- **Hardening**: endurecer cada componente según su guía (CIS Benchmarks).
- **Quitar lo innecesario**: features, paneles, cuentas por defecto.
- **Mensajes de error genéricos** en producción.
- **Automatizar** la configuración (IaC) para que sea repetible y auditable.
- **Parchear** a tiempo (semana 12: CVE y gestión de vulnerabilidades).

---

## ✅ Comprueba que entendiste

1. ¿Por qué una app con código perfecto puede ser vulnerable igual?
2. ¿Qué consigues si `/.git/` está expuesto?
3. Nombra dos cabeceras de seguridad y qué previene cada una.

[← Control de acceso](01-control-acceso-idor.md) · [Siguiente: Path traversal y archivos →](03-path-traversal-archivos.md)