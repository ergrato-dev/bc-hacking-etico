# 📂 Enumeración de contenido web

<img src="../0-assets/03-dir-busting.svg" alt="Directory busting" width="100%">

---

## 🎯 Objetivos de aprendizaje

- Descubrir directorios y archivos ocultos
- Interpretar los códigos de estado HTTP
- Usar extensiones y recursividad con criterio
- Leer pistas en robots.txt, sitemap y JavaScript

---

## 📚 Directory busting

Los servidores web tienen rutas que no están enlazadas en ninguna parte: `/admin`, `/backup`, `/.git`, `/config.php.bak`. Se descubren **probando** nombres de una wordlist.

### gobuster (modo dir)

```bash
gobuster dir -u http://objetivo \
  -w /usr/share/seclists/Discovery/Web-Content/common.txt \
  -x php,txt,html,bak -t 50
```

- `-x`: extensiones a probar en cada palabra
- `-t`: hilos

### ffuf (rápido y flexible)

```bash
ffuf -u http://objetivo/FUZZ \
  -w /usr/share/seclists/Discovery/Web-Content/directory-list-2.3-medium.txt \
  -e .php,.bak,.old -mc 200,204,301,302,403
```

- `FUZZ`: marca dónde se inserta cada palabra
- `-mc`: códigos a mostrar (*match codes*)

### feroxbuster (recursivo por defecto)

```bash
feroxbuster -u http://objetivo -w /usr/share/seclists/Discovery/Web-Content/common.txt -x php
```

---

## 🚦 Leer los códigos de estado

| Código | Significa | Qué hacer |
| --- | --- | --- |
| **200** | Existe y responde | ¡Explóralo! |
| **301 / 302** | Redirección | Sigue a dónde lleva; a veces `/admin` → `/admin/` |
| **401 / 403** | Existe pero prohibido | Interesante: hay algo que proteger |
| **404** | No existe | Ignorar |
| **429** | Demasiadas peticiones | Baja el ritmo |

Un **403** es oro: confirma que la ruta existe aunque no te dejen entrar. Hay técnicas de *bypass* de 403 (cabeceras, codificación de URL).

> 💡 Si **todo** devuelve 200, el servidor responde igual a cualquier ruta (página de error que da 200). Filtra por tamaño (`-fs`) o por palabras (`-fw`).

---

## 🧩 Extensiones y recursividad

- **Extensiones**: adapta a la tecnología. `.php` en PHP, `.aspx` en IIS, `.jsp` en Java. Añade siempre `.bak`, `.old`, `.txt`, `.zip` (copias olvidadas).
- **Recursividad**: al encontrar `/admin`, enumera `/admin/*`. feroxbuster lo hace solo; con gobuster se hace por niveles.

---

## 🗺️ Pistas gratis

Antes de la fuerza bruta, revisa lo que el sitio **regala**:

```bash
curl -s http://objetivo/robots.txt      # rutas que piden no indexar (¡las más jugosas!)
curl -s http://objetivo/sitemap.xml      # mapa del sitio
curl -s http://objetivo/ | grep -Eo 'src="[^"]+"|href="[^"]+"'   # enlaces y scripts
```

El `robots.txt` lista a menudo `/admin`, `/backup`, `/private`: justo lo que quieren ocultar. El JavaScript revela endpoints de API que no se ven navegando.

---

## ✅ Comprueba que entendiste

1. ¿Por qué un 403 es más interesante que un 404?
2. ¿Qué extensiones añadirías siempre, además de la del lenguaje?
3. ¿Qué dos archivos revisas **antes** de hacer fuerza bruta y por qué?

[← Enumeración DNS](02-enumeracion-dns.md) · [Siguiente: Vhosts y tecnologías →](04-vhosts-y-tecnologias.md)