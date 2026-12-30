# 🗺️ Escaneo con nmap

<img src="../0-assets/02-nmap-flujo.svg" alt="Flujo de un escaneo nmap" width="100%">

---

## 🎯 Objetivos de aprendizaje

- Seleccionar puertos y rangos para escanear
- Controlar la velocidad con las plantillas de timing
- Guardar la salida en todos los formatos
- Diseñar una estrategia de escaneo por fases

---

## 📚 Anatomía de un comando nmap

```bash
sudo nmap -sS -p- -T4 -oA escaneo objetivo
#         │    │    │   │          └─ objetivo (IP o dominio)
#         │    │    │   └─ guarda salida (3 formatos) con nombre "escaneo"
#         │    │    └─ plantilla de velocidad (T0 lento ... T5 insano)
#         │    └─ todos los puertos (1-65535)
#         └─ tipo de escaneo (SYN)
```

---

## 🎯 Seleccionar puertos

| Opción | Qué escanea |
| --- | --- |
| (nada) | Los 1000 puertos más comunes |
| `-p-` | **Todos** los 65535 |
| `-p 80,443,22` | Puertos concretos |
| `-p 1-1000` | Un rango |
| `-F` | Rápido: los 100 más comunes |
| `--top-ports 20` | Los N más frecuentes |

> 💡 Estrategia típica: un escaneo rápido primero (`-F` o top-ports) para orientarte, luego `-p-` a fondo sobre los hosts interesantes.

---

## ⏱️ Plantillas de timing

`-T0` a `-T5` regulan velocidad vs sigilo:

| Plantilla | Uso |
| --- | --- |
| `-T0` / `-T1` | Muy lento; evadir IDS (sigiloso) |
| `-T3` | Normal (por defecto) |
| `-T4` | Rápido; redes buenas, laboratorios |
| `-T5` | Insano; puede perder resultados |

En laboratorio, `-T4` es un buen equilibrio. En un pentest sigiloso, `-T1`.

---

## 💾 Guardar la salida

**Siempre** guarda la salida; la necesitarás para el informe:

```bash
sudo nmap -sS -p- -T4 -oA resultados/objetivo objetivo
```

`-oA` genera tres archivos:

- `.nmap`: legible para humanos
- `.xml`: para procesar con herramientas
- `.gnmap`: *grepeable* (`grep open objetivo.gnmap`)

Formatos individuales: `-oN` (normal), `-oX` (XML), `-oG` (grepeable).

---

## 🧭 Estrategia de escaneo por fases

```
1. Descubrir hosts     nmap -sn 192.168.56.0/24
2. Escaneo rápido      sudo nmap -F -T4 10.10.10.5
3. Todos los puertos   sudo nmap -p- -T4 -oA full 10.10.10.5
4. Profundo en abiertos sudo nmap -sV -sC -p 22,80,443 -oA deep 10.10.10.5
```

Escanear `-p-` **con** detección de versiones y scripts a la vez es lento. Primero encuentra los puertos abiertos; luego profundiza solo en ellos.

---

## ✅ Comprueba que entendiste

1. ¿Qué hace `-p-` y por qué no combinarlo de entrada con `-sV -sC`?
2. ¿Qué plantilla de timing usarías en un laboratorio y cuál para evadir un IDS?
3. ¿Qué tres archivos genera `-oA` y para qué sirve el `.gnmap`?

[← Fundamentos](01-fundamentos-escaneo.md) · [Siguiente: Detección de servicios →](03-deteccion-servicios.md)