# 🏋️ Ejercicio 03: Enumeración de directorios

**Tiempo:** 60 min · **Modo:** activo · **Blanco:** DVWA o Juice Shop en `localhost`

---

## 🎯 Objetivo

Descubrir rutas y archivos ocultos con directory busting.

## Paso 0: Blanco local

Usa el DVWA del ejercicio 01 (`http://localhost:8080`) o Juice Shop (`http://localhost:3000`).

## Paso 1: Pistas gratis

```bash
curl -s http://localhost:8080/robots.txt
curl -s http://localhost:8080/ | grep -Eo 'href="[^"]+"' | sort -u | head
```

**Responde:**
- ¿El `robots.txt` revela rutas interesantes?

## Paso 2: gobuster dir

```bash
gobuster dir -u http://localhost:8080 \
  -w /usr/share/seclists/Discovery/Web-Content/common.txt \
  -x php,txt,bak -t 50
```

**Responde:**
- ¿Qué rutas con código 200 encontraste?
- ¿Alguna con 403 (existe pero prohibida)?

## Paso 3: ffuf con filtros

```bash
ffuf -u http://localhost:8080/FUZZ \
  -w /usr/share/seclists/Discovery/Web-Content/directory-list-2.3-medium.txt \
  -mc 200,301,302,403 -t 40
```

Si todo da 200, filtra por tamaño:

```bash
ffuf -u http://localhost:8080/FUZZ -w .../common.txt -fs 1234
```

**Responde:**
- ¿Para qué sirve `-fs` y cuándo lo necesitas?

## Paso 4: feroxbuster recursivo

```bash
feroxbuster -u http://localhost:8080 -w /usr/share/seclists/Discovery/Web-Content/common.txt -x php -d 2
```

**Responde:**
- ¿Qué encontró la recursividad que una pasada simple no?

---

## ✅ Al terminar

- [ ] Revisé robots.txt antes de la fuerza bruta
- [ ] Encontré rutas con gobuster y ffuf
- [ ] Entiendo los códigos 200/301/403 y el filtrado por tamaño

[← Subdominios](02-fuerza-bruta-subdominios.md) · [Siguiente: Vhosts y tecnologías →](04-vhosts-tecnologias.md)