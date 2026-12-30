# 🏋️ Ejercicio 04: Virtual hosts y tecnologías

**Tiempo:** 55 min · **Modo:** activo · **Blanco:** sala autorizada o blanco local

---

## 🎯 Objetivo

Enumerar vhosts e identificar la pila tecnológica de un sitio.

## Paso 1: Identifica tecnologías

```bash
whatweb http://localhost:3000
curl -sI http://localhost:3000
```

**Responde:**
- ¿Qué servidor, lenguaje y framework revela?
- ¿Qué cabecera delata el lenguaje? ¿Hay cabeceras de seguridad ausentes?

## Paso 2: El favicon

```bash
curl -s http://localhost:3000/favicon.ico | md5sum
```

**Responde:**
- ¿Para qué sirve el hash del favicon en Shodan?

## Paso 3: Vhost fuzzing (sala autorizada)

Contra una sala de TryHackMe con vhosts (IP `10.10.X.X`):

```bash
ffuf -u http://10.10.X.X -H "Host: FUZZ.objetivo.thm" \
  -w /usr/share/seclists/Discovery/DNS/subdomains-top1million-5000.txt \
  -fs AJUSTA
```

Primero mira el tamaño de la respuesta por defecto para elegir `-fs`:

```bash
curl -s -o /dev/null -w "%{size_download}\n" http://10.10.X.X
```

**Responde:**
- ¿Qué vhosts distintos encontraste?
- ¿En qué se diferencia esto de la fuerza bruta de DNS del ejercicio 02?

## Paso 4: nikto

```bash
nikto -h http://localhost:8080
```

**Responde:**
- Nombra tres hallazgos de nikto y por qué importan.
- ¿Por qué nikto no sirve para un pentest sigiloso?

## Paso 5: El inventario

Reúne por cada host: tecnología, directorios (200/403), archivos interesantes, vhosts y hallazgos de nikto, en `inventario-web.md`.

---

## ✅ Al terminar

- [ ] Identifiqué la pila tecnológica
- [ ] Hice vhost fuzzing y lo distingo del DNS brute force
- [ ] Tengo un `inventario-web.md` por host

[← Directorios](03-enumeracion-directorios.md) · [Proyecto →](../3-proyecto/proyecto-enumeracion-activa.md)