# 🔧 Explotación manual: por qué y cómo

<img src="../0-assets/01-manual-vs-framework.svg" alt="Manual vs framework" width="100%">

---

## 🎯 Objetivos de aprendizaje

- Entender cuándo Metasploit no basta
- Conocer la metodología de la explotación manual
- Valorar entender el exploit, no solo lanzarlo
- Situar la explotación manual en certificaciones y pentest real

---

## 📚 ¿Por qué a mano, si existe Metasploit?

Metasploit (semana 13) es potente, pero tiene límites:

- **No hay módulo** para la vulnerabilidad concreta.
- El módulo **no funciona** en esa versión o configuración exacta.
- El entorno **detecta** y bloquea los payloads conocidos de Metasploit.
- Necesitas **adaptar** un exploit público a tu objetivo.
- Certificaciones como **OSCP** limitan o prohíben Metasploit: hay que saber hacerlo a mano.

> 💡 Entender la explotación manual te hace **independiente**. Metasploit es una herramienta; saber qué hace por dentro es la habilidad.

---

## 🧭 Metodología

La explotación manual sigue una lógica clara:

```
1. Identificar la vulnerabilidad (semanas 08-12)
2. Encontrar o escribir un exploit (searchsploit, GitHub, propio)
3. Entender qué hace el exploit línea a línea
4. Adaptarlo: IP, puertos, offsets, rutas
5. Preparar el listener (netcat, Python)
6. Ejecutar y obtener la shell
7. Estabilizar y continuar (post-explotación, sem 20)
```

---

## 🎯 Entender antes de ejecutar

El error de principiante es copiar y pegar un exploit sin leerlo. Problemas:

- Un «PoC» de internet puede ser un **troyano** contra ti.
- Un exploit mal entendido **tumba** el servicio (viola las reglas de compromiso).
- Si falla, no sabrás **por qué** ni cómo arreglarlo.

Entender el exploit te permite **adaptarlo**, **depurarlo** y **explicarlo** en el informe.

---

## 🧱 Tipos de explotación manual

| Tipo | Ejemplo |
| --- | --- |
| **Inyección a RCE** | Command injection, LFI→RCE, carga de webshell (semanas 08-09) |
| **Exploits de servicio** | Adaptar un PoC para un servicio vulnerable |
| **Corrupción de memoria** | Desbordamientos de búfer (visión conceptual) |
| **Encadenamiento** | Varias vulnerabilidades menores combinadas en un compromiso |

---

## 🔗 Lo que ya sabes

Gran parte de la explotación manual ya la viste:

- **Webshells y LFI→RCE**: semana 09.
- **Command injection**: semanas 08-09.
- **De versión a exploit**: semanas 07 y 12.

Esta semana lo unes y aprendes a obtener y estabilizar shells **sin** Metasploit.

---

## ✅ Comprueba que entendiste

1. Da tres razones para explotar a mano en vez de con Metasploit.
2. ¿Por qué entender un exploit importa más que ejecutarlo?
3. ¿Qué pasos sigue la metodología de explotación manual?

[← Volver a la semana](../README.md) · [Siguiente: Shells manuales →](02-shells-manuales.md)