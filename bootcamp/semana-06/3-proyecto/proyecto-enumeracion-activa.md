# 🎯 Proyecto: Enumeración activa de un objetivo de laboratorio

<!-- uso-ia:inicio -->
> [!IMPORTANT]
> **Declara el uso de IA.** Tu entrega incluye un archivo `USO-IA.md`, también si no usaste IA. Sin él
> no se evalúa. Copia la [plantilla](../../../docs/plantillas/USO-IA.md) y lee la [política de uso de IA](../../../docs/uso-de-ia.md).
<!-- uso-ia:fin -->

## 📋 Descripción

Partiendo del reconocimiento pasivo (semana 05), realizarás una **enumeración activa** completa de un objetivo de laboratorio autorizado y entregarás un **inventario de la superficie de ataque** en formato de informe.

> ⚖️ **Objetivo autorizado, obligatorio.** Usa **uno**:
> - Una sala de **TryHackMe** o **HackTheBox** de enumeración (recomendado).
> - Una VM vulnerable en tu red host-only (**Metasploitable 2**, DVWA, etc.).
> - El objetivo que te asigne el instructor.
>
> Reconocimiento activo contra un tercero sin autorización escrita es delito (Ley 1273 de 2009). No hay excepción.

---

## 🏢 Escenario

El cliente autorizó la fase de **enumeración**. Quiere un inventario de todo lo que expone el objetivo —subdominios o vhosts, directorios, archivos, tecnologías— que sirva de base para decidir qué atacar en las fases siguientes.

---

## 📝 Entregables

### Incremento 1: enumeración (18 pts)

Documento `enumeracion.md` con el comando usado para cada hallazgo:

1. **Hosts/subdominios o vhosts**: fuerza bruta de DNS o vhost fuzzing, según el objetivo. Indica método y wordlist.
2. **Contenido web**: directorios y archivos (200/301/403), con la herramienta usada.
3. **Pistas**: lo encontrado en `robots.txt`, `sitemap.xml` o JavaScript.
4. **Tecnologías**: servidor, lenguaje, framework, CMS y versiones (whatweb + cabeceras).
5. **Barrido nikto**: hallazgos relevantes.

### Incremento 2: inventario e informe (12 pts)

Documento `inventario.md` con:

1. **Mapa de la superficie**: diagrama o árbol host → servicios → rutas.
2. **Hallazgos priorizados**: cada uno con qué es, por qué importa y qué investigar después. Ejemplo: «`/config.php.bak` (200): posible fuga de credenciales de BD».
3. **Comparación activo vs pasivo**: qué encontró la enumeración activa que el OSINT pasivo no.
4. **Siguiente paso**: por dónde empezarías Web Hacking (semanas 08-09) y por qué.
5. **Nota de ruido**: estima cuánto ruido generaste (peticiones, nikto) y cómo lo reducirías en un pentest sigiloso.

---

## 🎓 Criterios de evaluación

| Criterio | Puntos | Se verifica |
| --- | --- | --- |
| Enumeración DNS/vhost con método | 8 | Comando y wordlist por hallazgo |
| Enumeración de contenido web | 8 | Rutas con su código de estado |
| Identificación de tecnologías | 4 | Servidor, lenguaje, versiones |
| Inventario y priorización | 6 | Mapa claro, riesgo justificado |
| Rigor ético y manejo del ruido | 4 | Objetivo autorizado; conciencia de huella |

> En la jornada nocturna hay un solo incremento (30 pts) con los mismos criterios.

---

## 📌 Reglas

- Objetivo **autorizado**. En la sustentación demostrarás que lo era.
- Guarda la salida cruda de cada herramienta como evidencia.
- No exploites nada todavía: esta semana es **enumerar**, no atacar. Explotar es desde la semana 08.

[← Ejercicios](../2-ejercicios/04-vhosts-tecnologias.md) · [Semana](../README.md)