# 🏋️ Ejercicio 04: SSRF y lógica de negocio

**Tiempo:** 55 min · **Blanco:** PortSwigger Academy (SSRF) y Juice Shop

---

## 🎯 Objetivo

Explotar SSRF y un fallo de lógica de negocio.

## Paso 1: SSRF básico (PortSwigger Academy)

Abre el lab *Basic SSRF against the local server*. Captura la petición de comprobación de stock y cambia la URL interna:

```
stockApi=http://localhost/admin
```

**Responde:**
- ¿Accediste al panel interno a través del servidor? ¿Por qué tú no llegas directo pero el servidor sí?

## Paso 2: SSRF contra metadatos (concepto)

En entornos cloud, el objetivo clásico:

```
http://169.254.169.254/latest/meta-data/iam/security-credentials/
```

**Responde:**
- ¿Por qué esta URL es tan peligrosa en un SSRF en la nube?

## Paso 3: Lógica de negocio (Juice Shop)

Intenta manipular una compra o un cupón: cantidades negativas, repetir un descuento, saltar un paso.

**Responde:**
- ¿Qué regla rompiste? ¿Un escáner automático lo habría detectado? ¿Por qué no?

## Paso 4: Manipular el flujo

Busca una petición de varios pasos (registro, checkout) y altera un campo de estado (`role`, `step`, `price`).

**Responde:**
- ¿Lograste un efecto no previsto (precio, privilegio)?

## Paso 5: Defensa

**Responde:**
- ¿Qué lista blanca frena el SSRF del paso 1?
- ¿En qué lado se validan las reglas de negocio y por qué?

---

## ✅ Al terminar

- [ ] Exploté un SSRF en un lab autorizado
- [ ] Entiendo el peligro del endpoint de metadatos cloud
- [ ] Rompí una regla de lógica de negocio y sé su defensa

[← Path traversal](03-path-traversal.md) · [Proyecto →](../3-proyecto/proyecto-pentest-web.md)