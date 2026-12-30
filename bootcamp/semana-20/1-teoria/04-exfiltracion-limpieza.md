# 📤 Exfiltración y limpieza

<img src="../0-assets/04-exfil-limpieza.svg" alt="Exfiltración y limpieza" width="100%">

---

## 🎯 Objetivos de aprendizaje

- Entender la exfiltración de datos como prueba de impacto
- Conocer los canales de exfiltración y su detección
- Hacer una limpieza responsable
- Cerrar la post-explotación con método

---

## 📚 Exfiltración: demostrar el impacto

La **exfiltración** es sacar datos del objetivo. En un pentest **no** se roban datos reales: se **demuestra** que se podría, con una muestra mínima o datos de prueba, para probar el impacto al cliente («pude acceder a la base de clientes y sacarla»).

---

## 📡 Canales de exfiltración

| Canal | Detección (lo que ve el defensor) |
| --- | --- |
| **HTTP/HTTPS** | Tráfico saliente inusual a dominios raros |
| **DNS** | Consultas DNS anómalas (exfil por DNS) |
| **ICMP** | Ping con datos en el payload |
| **Servicios en la nube** | Subida a almacenamiento externo |

```bash
# Ejemplo demostrativo: servir y descargar una muestra
# en el objetivo
tar czf /tmp/muestra.tgz /ruta/datos_de_prueba
# transferir por el canal acordado
```

> 💡 El lado defensivo: la **DLP** (prevención de pérdida de datos) y el análisis de tráfico detectan exfiltración. Tu informe debe decir **por qué canal** saliste y si el cliente lo detectó.

---

## 🧹 Limpieza responsable

Al terminar, **devuelve el sistema a su estado**:

| Quitar | Cómo |
| --- | --- |
| Persistencia | Eliminar tareas, claves, servicios que instalaste |
| Herramientas subidas | Borrar linpeas, chisel, payloads |
| Cuentas creadas | Eliminarlas |
| Archivos temporales | Limpiar `/tmp`, staging |

```bash
# Ejemplo
rm -f /tmp/linpeas.sh /tmp/muestra.tgz
# quitar la clave SSH que añadiste, la tarea cron, etc.
```

> ⚠️ **No borres logs del sistema** para «limpiar tu rastro»: eso es anti-forense de atacante real, destruye evidencia del cliente y no es tu trabajo. Documenta lo que hiciste; **no** ocultes que lo hiciste. La limpieza quita **tus artefactos**, no la evidencia.

---

## 📝 Documentar todo

Cada acción de post-explotación va al informe (semana 23):

- Qué recolectaste (sin exponer datos reales).
- Qué persistencia instalaste **y eliminaste**.
- Por dónde pivotaste y qué alcanzaste.
- Qué exfiltraste (muestra) y por qué canal.
- Qué limpiaste.

---

## 🔗 Cierre

```
20 Post-explotación → impacto, persistencia, pivoting, exfiltración, limpieza
21 Contenedores y nube → nuevos entornos
22 Aplicaciones con LLM → nueva superficie
23 Reporte → convertir todo esto en valor para el cliente
```

---

## ✅ Comprueba que entendiste

1. ¿Cómo se demuestra la exfiltración sin robar datos reales?
2. ¿Qué incluye una limpieza responsable y qué **no** debes borrar?
3. ¿Por qué documentar cada acción de post-explotación?

[← Pivoting](03-pivoting.md) · [Ejercicios →](../2-ejercicios/01-recoleccion-persistencia.md)