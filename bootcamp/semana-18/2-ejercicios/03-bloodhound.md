# 🏋️ Ejercicio 03: Caminos con BloodHound

**Tiempo:** 60 min · **Blanco:** laboratorio AD autorizado

---

## 🎯 Objetivo

Recolectar datos de AD y encontrar caminos a Domain Admin.

## Paso 1: Recolecta

```bash
bloodhound-python -u usuario -p clave -d empresa.local -ns DC_IP -c all -o datos
```

(O `SharpHound` desde una máquina Windows del dominio.)

**Responde:**
- ¿Cuántos nodos recolectó? ¿Usuarios, equipos, grupos?

## Paso 2: Carga en BloodHound

Abre BloodHound, arrastra los JSON recolectados.

**Responde:**
- ¿Qué muestra el panel de resumen del dominio?

## Paso 3: Caminos a Domain Admin

Ejecuta la consulta **"Shortest Paths to Domain Admins"**.

**Responde:**
- ¿Hay un camino desde tu usuario hasta Domain Admin? Descríbelo paso a paso (quién puede hacer qué sobre quién).

## Paso 4: Permisos peligrosos

Busca aristas como `GenericAll`, `WriteDacl`, `ForceChangePassword`.

**Responde:**
- ¿Qué permiso peligroso encontraste y qué permite?

## Paso 5: Reflexión

**Responde:**
- ¿Por qué BloodHound encuentra caminos que a mano no verías?

---

## ✅ Al terminar

- [ ] Recolecté datos con bloodhound-python
- [ ] Encontré el camino más corto a Domain Admin
- [ ] Identifiqué un permiso peligroso

[← Enumeración](02-enumeracion.md) · [Siguiente: Kerberos →](04-kerberos.md)