# 🔍 OSINT y reconocimiento pasivo

<img src="../0-assets/01-osint-fuentes.svg" alt="Fuentes de OSINT" width="100%">

---

## 🎯 Objetivos de aprendizaje

- Entender qué es OSINT y por qué abre casi todo pentest
- Diferenciar reconocimiento **pasivo** de **activo**
- Reconocer los límites legales del reconocimiento
- Organizar la información recolectada de forma reutilizable

---

## 📚 ¿Qué es OSINT?

**OSINT** (*Open Source Intelligence*) es la obtención de información a partir de **fuentes públicas**: sitios web, registros de dominios, redes sociales, documentos publicados, buscadores, repositorios de código y bases de brechas.

En un pentest, OSINT es la fase 2 de PTES (*Intelligence Gathering*, semana 04). Cuanto mejor conozcas el objetivo **antes** de tocarlo, menos ruido harás después y más vectores encontrarás.

> 💡 Regla del oficio: el 80 % de un ataque dirigido exitoso empieza con reconocimiento, no con un exploit.

---

## 🔇 Pasivo vs 🔊 activo

| | Reconocimiento pasivo | Reconocimiento activo |
| --- | --- | --- |
| **Contacto con el objetivo** | Ninguno directo | Se envían paquetes al objetivo |
| **Ejemplos** | whois, Shodan, Google, crt.sh | nmap, enumeración DNS por fuerza bruta, banner grabbing |
| **Huella que deja** | Casi nula | Queda en los logs del objetivo |
| **Riesgo de detección** | Muy bajo | Medio a alto |
| **Semana** | 05 | 06 y 07 |

Esta semana es **100 % pasiva**: consultas a terceros (buscadores, registros, servicios de terceros) que ya tienen la información. No tocas la infraestructura del objetivo.

```
┌──────────────┐     consulta      ┌─────────────────┐
│   Pentester  │ ────────────────► │  Tercero        │
│              │ ◄──────────────── │  (Shodan, DNS,  │
└──────────────┘    información     │   Google, etc.) │
                                   └─────────────────┘
        El objetivo NO se entera: nunca le enviamos nada.
```

---

## 🦶 Footprinting: la huella digital

El **footprinting** es dibujar el mapa del objetivo con lo que publica, a propósito o sin querer:

- **Dominios y subdominios**: `empresa.com`, `vpn.empresa.com`, `dev.empresa.com`
- **Rangos de IP y ASN**: qué direcciones le pertenecen
- **Tecnologías**: servidores web, CMS, frameworks, versiones
- **Personas**: empleados, correos, cargos, teléfonos
- **Documentos**: PDF, Office con metadatos
- **Fugas**: credenciales en brechas, secretos en GitHub

Cada dato alimenta al siguiente: un subdominio `dev.` revela un entorno de pruebas; un correo revela el formato `nombre.apellido@empresa.com` para toda la organización.

---

## ⚖️ Lo legal: pasivo no es sinónimo de permitido

Consultar fuentes públicas **no suele** constituir acceso abusivo, porque no entras a ningún sistema ajeno. Pero hay matices:

- **Términos de servicio**: raspar LinkedIn o Shodan de forma automática puede violar sus TOS y costarte la cuenta.
- **Datos personales**: en Colombia, la **Ley 1581 de 2012** regula el tratamiento de datos personales. Recolectarlos y guardarlos tiene reglas aunque sean públicos.
- **Alcance del contrato**: en un pentest real, el OSINT también se acuerda por escrito (semana 04). Investigar a empleados en redes sociales puede estar **fuera** de alcance.
- **Intención**: usar lo encontrado para extorsionar, suplantar o acceder sin permiso **sí** es delito (Ley 1273 de 2009).

> ⚠️ En este bootcamp practicas contra **tu propio dominio**, dominios de demostración (`example.com`), o laboratorios autorizados (TryHackMe, HackTheBox). Nunca contra terceros sin permiso.

---

## 🗂️ Organizar lo recolectado

OSINT sin orden es ruido. Desde el primer comando, guarda todo de forma estructurada. Un esquema simple:

```
objetivo/
├── dominios.txt         # dominios y subdominios encontrados
├── ips.txt              # direcciones y rangos
├── correos.txt          # correos y formato
├── personas.md          # empleados, cargos, perfiles
├── tecnologias.md       # servidores, CMS, versiones
├── hallazgos.md         # fugas, documentos, cosas interesantes
└── evidencias/          # capturas y archivos descargados
```

Herramientas como **Maltego**, **SpiderFoot** o **Recon-ng** automatizan y correlacionan esto, pero primero hay que entender qué se busca y por qué.

---

## ✅ Comprueba que entendiste

1. ¿Por qué el objetivo no detecta el reconocimiento pasivo?
2. Da dos ejemplos de información pública que ayude a un atacante.
3. Consultar fuentes públicas no es delito. ¿Qué tres cosas sí pueden serlo?

---

### Continúa

[← Volver a la semana](../README.md) · [Siguiente: Footprinting de DNS →](02-footprinting-dns.md)