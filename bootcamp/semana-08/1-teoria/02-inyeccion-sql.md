# 💉 Inyección SQL

<img src="../0-assets/02-sqli.svg" alt="Inyección SQL" width="100%">

---

## 🎯 Objetivos de aprendizaje

- Entender por qué ocurre la inyección SQL
- Detectar una inyección manualmente
- Conocer los tipos (in-band, blind) y sqlmap
- Prevenirla con consultas parametrizadas

> 📍 En **OWASP Top 10:2025**, la inyección es **A05:2025 - Injection**.

---

## 📚 ¿Por qué ocurre?

Una aplicación construye una consulta SQL **concatenando** la entrada del usuario:

```python
# VULNERABLE
query = "SELECT * FROM usuarios WHERE nombre = '" + entrada + "'"
```

Si `entrada` es `admin`, la consulta es normal. Pero si el usuario envía `' OR '1'='1`:

```sql
SELECT * FROM usuarios WHERE nombre = '' OR '1'='1'
```

`'1'='1'` siempre es verdadero: la consulta devuelve **todos** los usuarios. El atacante ha cambiado la lógica de la consulta.

---

## 🔎 Detectar una inyección

El primer indicio: meter una comilla y ver si algo se rompe.

```
entrada:  admin'
resultado: error SQL  → ¡probable inyección!
```

Pruebas clásicas en un campo o parámetro:

| Payload | Qué prueba |
| --- | --- |
| `'` | ¿Rompe la consulta? |
| `' OR '1'='1` | Bypass de autenticación |
| `' OR 1=1 -- -` | Comentar el resto de la consulta |
| `' ORDER BY 5 -- -` | Número de columnas |
| `' UNION SELECT 1,2,3 -- -` | Extraer datos de otras tablas |

---

## 🧬 Tipos de inyección

- **In-band / UNION**: los datos vuelven en la misma respuesta. La más fácil de explotar.
- **Error-based**: el mensaje de error revela datos.
- **Blind (ciega)**: la respuesta no cambia visiblemente, pero sí su comportamiento:
  - **Booleana**: `' AND 1=1` (verdadero) vs `' AND 1=2` (falso) cambian la página.
  - **Basada en tiempo**: `' AND SLEEP(5) -- -` retrasa la respuesta si es vulnerable.

---

## 🤖 sqlmap: automatizar

**sqlmap** detecta y explota inyecciones automáticamente:

```bash
sqlmap -u "http://objetivo/perfil?id=1" --batch
sqlmap -u "http://objetivo/perfil?id=1" --dbs           # lista bases de datos
sqlmap -u "http://objetivo/perfil?id=1" -D tienda --tables
sqlmap -u "http://objetivo/perfil?id=1" -D tienda -T usuarios --dump
```

Para peticiones POST o con sesión, guarda la petición de Burp y pásala:

```bash
sqlmap -r peticion.txt --batch
```

> ⚠️ sqlmap es potente y **ruidoso**. Úsalo solo contra objetivos autorizados; `--dump` extrae datos reales.

---

## 🛡️ Prevención: consultas parametrizadas

La causa es concatenar. La solución es **separar** la consulta de los datos con *prepared statements*:

```python
# SEGURO: el valor nunca se interpreta como SQL
cur.execute("SELECT * FROM usuarios WHERE nombre = %s", (entrada,))
```

- **Siempre** consultas parametrizadas / ORM.
- Validar y limitar la entrada (tipo, longitud).
- Principio de **mínimo privilegio** en la cuenta de BD.
- Un WAF ayuda, pero no sustituye al código seguro.

> 🔗 Esto es exactamente lo que, como desarrollador, aprendiste a **mitigar** en bc-cybersecurity (semana 09). Aquí lo **explotas** para entenderlo de verdad.

---

## ✅ Comprueba que entendiste

1. ¿Por qué `' OR '1'='1` salta un login vulnerable?
2. ¿Qué diferencia una inyección ciega booleana de una basada en tiempo?
3. ¿Cuál es la defensa correcta y por qué un WAF no basta?

[← Anatomía web y Burp](01-anatomia-web-burp.md) · [Siguiente: XSS →](03-xss.md)