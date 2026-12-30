# 📁 Path traversal y carga de archivos

<img src="../0-assets/03-path-traversal.svg" alt="Path traversal" width="100%">

---

## 🎯 Objetivos de aprendizaje

- Explotar *path traversal* para leer archivos del sistema
- Entender LFI y RFI
- Reconocer una carga de archivos insegura
- Conocer las defensas

---

## 📚 Path traversal (directory traversal)

La aplicación usa entrada del usuario para construir una **ruta de archivo**:

```
GET /descargar?archivo=informe.pdf
```

Si no valida, el atacante **sube** por el árbol de directorios con `../`:

```
GET /descargar?archivo=../../../../etc/passwd
```

Cada `../` sube un nivel. Con suficientes, llega a la raíz y lee archivos del sistema: `/etc/passwd`, configuraciones, claves.

Variantes para saltar filtros:

```
..%2f..%2f..%2fetc%2fpasswd        # URL-encoded
....//....//etc/passwd             # doble, si filtran "../"
..%252f..%252f                     # doble codificación
```

---

## 🗂️ LFI y RFI

Cuando la ruta se **incluye** y ejecuta (típico en PHP):

- **LFI (Local File Inclusion)**: incluir un archivo **local**. Leer `/etc/passwd`, o lograr ejecución de código incluyendo logs envenenados o `php://filter`.
- **RFI (Remote File Inclusion)**: incluir un archivo **remoto** del atacante → ejecución de código directa. Hoy es raro (suele estar desactivado).

```
?page=../../../../etc/passwd
?page=php://filter/convert.base64-encode/resource=config.php
```

---

## ⬆️ Carga de archivos insegura

Si una app deja subir archivos sin validar, puedes subir una **webshell** (código que ejecuta comandos):

```php
<?php system($_GET['cmd']); ?>
```

Si se sube como `shell.php` y el servidor lo ejecuta, tienes ejecución remota de comandos (RCE).

Técnicas para saltar filtros:

- Extensiones alternativas: `.phtml`, `.php5`, `.pHp`.
- Doble extensión: `shell.php.jpg`.
- Falsear el `Content-Type` a `image/jpeg`.
- *Magic bytes*: añadir cabecera de imagen al inicio.

> ⚠️ Subir una webshell es ejecución de código: **solo** en laboratorio autorizado. Fuera de él es delito grave.

---

## 🛡️ Defensas

| Vulnerabilidad | Defensa |
| --- | --- |
| **Path traversal** | Nunca usar entrada en rutas; normalizar y validar; lista blanca de archivos |
| **LFI/RFI** | Desactivar inclusión remota; no incluir según entrada del usuario |
| **Carga insegura** | Lista blanca de extensiones y tipo real; renombrar; guardar fuera del *webroot*; servidor que no ejecute esa carpeta |

---

## ✅ Comprueba que entendiste

1. ¿Qué hace `../../../../etc/passwd` en un parámetro de archivo?
2. ¿Qué diferencia hay entre LFI y RFI?
3. ¿Por qué guardar las subidas fuera del *webroot* mitiga la webshell?

[← Configuración insegura](02-configuracion-insegura.md) · [Siguiente: SSRF y lógica →](04-ssrf-logica-negocio.md)