# 🛰️ Escáneres de vulnerabilidades

<img src="../0-assets/02-escaner.svg" alt="Escáner de vulnerabilidades" width="100%">

---

## 🎯 Objetivos de aprendizaje

- Entender cómo funciona un escáner de vulnerabilidades
- Comparar Nessus y OpenVAS/GVM
- Diferenciar escaneos autenticados y no autenticados
- Conocer los límites de los escáneres

---

## 📚 ¿Qué hace un escáner?

Un **escáner de vulnerabilidades** automatiza lo que harías a mano: descubre servicios, detecta versiones y las compara con una enorme base de **comprobaciones** (plugins/NVTs) para listar vulnerabilidades conocidas.

```
Escáner → descubre hosts → detecta servicios y versiones
       → ejecuta miles de comprobaciones → reporte con CVE y severidad
```

No es magia: es automatización a escala del escaneo (semana 07) más una base de conocimiento actualizada.

---

## 🔧 Nessus vs OpenVAS/GVM

| | **Nessus** (Tenable) | **OpenVAS / GVM** (Greenbone) |
| --- | --- | --- |
| **Licencia** | Comercial; **Essentials** gratis hasta 16 IP | Libre y abierto |
| **En Kali** | Se instala aparte | Disponible (`gvm`) |
| **Comprobaciones** | Plugins de Tenable | NVTs de Greenbone |
| **Uso** | Estándar de la industria | Alternativa libre muy capaz |

Para aprender, **Nessus Essentials** o **OpenVAS** bastan. Ambos tienen interfaz web.

> 💡 Hay escáneres especializados: **nuclei** (plantillas de la comunidad, muy usado en bug bounty), **nikto** (web, semana 06), **trivy** (contenedores e imágenes, visto en bc-cybersecurity semana 15).

---

## 🔐 Autenticado vs no autenticado

| Escaneo | Cómo | Qué ve |
| --- | --- | --- |
| **No autenticado** | Desde fuera, sin credenciales | Lo que ve un atacante externo: servicios y versiones expuestos |
| **Autenticado** (credentialed) | Con credenciales del sistema | **Mucho más**: parches faltantes, configuración, software instalado |

El escaneo **autenticado** da menos falsos positivos y una foto real del parcheo, porque consulta el sistema por dentro. En un pentest se acuerda si se proveen credenciales.

---

## 🚧 Los límites

- **Falsos positivos**: reporta cosas que no son explotables. Hay que verificar.
- **Falsos negativos**: no detecta lo que no está en su base (0-days, lógica de negocio).
- **Ruido**: un escaneo completo es muy visible y puede afectar servicios frágiles.
- **No piensa**: encadenar vulnerabilidades, lógica de negocio y 0-days siguen siendo trabajo humano.

> ⚠️ Un escáner **complementa** al pentester, no lo sustituye. El informe no es «pegué la salida del escáner».

---

## ✅ Comprueba que entendiste

1. ¿En qué se parece un escáner a lo que hiciste a mano en la semana 07?
2. ¿Qué ve un escaneo autenticado que uno no autenticado no?
3. ¿Qué tipos de problema **no** detecta un escáner?

[← Gestión de vulnerabilidades](01-gestion-vulnerabilidades.md) · [Siguiente: Ejecutar y leer →](03-ejecutar-interpretar.md)