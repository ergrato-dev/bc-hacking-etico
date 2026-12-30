# 🏋️ Ejercicio 01: Control de acceso e IDOR

**Tiempo:** 60 min · **Blanco:** OWASP Juice Shop / PortSwigger Academy

> ⚖️ Solo aplicaciones que tú levantes o laboratorios autorizados.

---

## 🎯 Objetivo

Encontrar y explotar fallos de control de acceso.

## Paso 0: Blanco

Juice Shop (`localhost:3000`) con dos cuentas creadas, o los labs de *Access control* de PortSwigger Academy.

## Paso 1: IDOR horizontal

Inicia sesión con la cuenta A. Busca una petición con un identificador (por ejemplo, tu cesta o tus pedidos) en Burp. Cambia el ID por el de la cuenta B.

```
GET /rest/basket/1      ← tu cesta
GET /rest/basket/2      ← ¿la de otro usuario?
```

**Responde:**
- ¿Viste datos ajenos? ¿El servidor comprobó la propiedad?

## Paso 2: Enumerar con Intruder

Manda la petición a Intruder, marca el ID como posición y recórrelo `1..20`.

**Responde:**
- ¿Cuántas cuentas pudiste leer? ¿Cómo distingues una respuesta con datos?

## Paso 3: Escalada vertical

Busca una ruta de administración (`/#/administration` en Juice Shop) estando como usuario normal.

**Responde:**
- ¿Accediste sin ser admin? ¿El control estaba solo en el menú (cliente) o también en el endpoint?

## Paso 4: Forced browsing

Con ffuf (semana 06), busca rutas administrativas:

```bash
ffuf -u http://localhost:3000/FUZZ -w /usr/share/seclists/Discovery/Web-Content/common.txt -mc 200
```

**Responde:**
- ¿Alguna ruta sensible responde sin autorización?

## Paso 5: Defensa

**Responde:**
- ¿Qué comprobación, y en qué lado (cliente/servidor), habría frenado el IDOR del paso 1?

---

## ✅ Al terminar

- [ ] Exploté un IDOR horizontal
- [ ] Probé escalada vertical y forced browsing
- [ ] Sé dónde debe ir la comprobación de acceso

[← Teoría](../1-teoria/04-ssrf-logica-negocio.md) · [Siguiente: Configuración insegura →](02-configuracion-insegura.md)