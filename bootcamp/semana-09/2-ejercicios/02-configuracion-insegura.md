# 🏋️ Ejercicio 02: Configuración insegura

**Tiempo:** 55 min · **Blanco:** DVWA, Juice Shop o VM vulnerable local

---

## 🎯 Objetivo

Detectar configuraciones inseguras y credenciales por defecto.

## Paso 1: Barrido con nikto

```bash
nikto -h http://localhost:8080
```

**Responde:**
- ¿Qué archivos o paneles por defecto encontró? ¿Qué métodos HTTP permite?

## Paso 2: Cabeceras de seguridad

```bash
curl -sI http://localhost:3000
```

**Responde:**
- ¿Faltan `Content-Security-Policy`, `X-Frame-Options`, `X-Content-Type-Options`? ¿Contra qué deja expuesta cada ausencia?

## Paso 3: Credenciales por defecto

Con el servicio/producto detectado (semana 07), prueba credenciales por defecto:

```bash
head /usr/share/seclists/Passwords/Default-Credentials/default-passwords.csv
```

**Responde:**
- ¿Alguna cuenta por defecto funcionó?

## Paso 4: Archivos expuestos

```bash
curl -s http://objetivo/.git/config
curl -s http://objetivo/robots.txt
curl -s http://objetivo/server-status
```

**Responde:**
- ¿Hay un `.git/` expuesto? Si sí, ¿qué implicaría (recuerda `git-dumper`)?

## Paso 5: Errores verbosos

Provoca un error (una comilla, un tipo inválido) y observa la respuesta.

**Responde:**
- ¿El error revela rutas, versiones o *stack traces*? ¿Qué le da eso al atacante?

---

## ✅ Al terminar

- [ ] Corrí nikto y revisé cabeceras
- [ ] Probé credenciales por defecto
- [ ] Busqué archivos sensibles y errores verbosos

[← IDOR](01-idor.md) · [Siguiente: Path traversal →](03-path-traversal.md)