# 🏋️ Ejercicio 01: Escaneo básico y estados de puertos

**Tiempo:** 50 min · **Blanco:** `scanme.nmap.org` (autorizado por Nmap) y tu laboratorio

> ⚖️ `scanme.nmap.org` es un host que **Nmap autoriza expresamente** para practicar, con un ritmo razonable (no lo martillees). Para todo lo demás, usa tu laboratorio local o salas autorizadas.

---

## 🎯 Objetivo

Realizar los primeros escaneos e interpretar los estados de puertos.

## Paso 1: Escaneo por defecto

```bash
nmap scanme.nmap.org
```

**Responde:**
- ¿Qué puertos aparecen como `open`?
- ¿Qué servicio asocia nmap a cada uno?

## Paso 2: SYN scan (con root)

```bash
sudo nmap -sS scanme.nmap.org
```

**Responde:**
- ¿Cambia el resultado respecto al escaneo por defecto? ¿Por qué `-sS` necesita `sudo`?

## Paso 3: Puertos concretos y rango completo

```bash
nmap -p 22,80,443 scanme.nmap.org
sudo nmap -p- -T4 scanme.nmap.org       # todos los puertos (tarda)
```

**Responde:**
- ¿Encontró `-p-` algún puerto que el escaneo por defecto no?

## Paso 4: Estados en tu laboratorio

Contra una VM local o el DVWA en Docker:

```bash
sudo nmap -sS 127.0.0.1
```

**Responde:**
- ¿Ves puertos `closed` o `filtered`? ¿Qué te dice cada estado sobre el host?

## Paso 5: Host con firewall

```bash
sudo nmap -Pn scanme.nmap.org
```

**Responde:**
- ¿Para qué sirve `-Pn` y cuándo es necesario?

---

## ✅ Al terminar

- [ ] Hice escaneos por defecto, SYN y de rango completo
- [ ] Distingo open / closed / filtered
- [ ] Entiendo cuándo usar `-Pn`

[← Teoría](../1-teoria/04-nse-scripts.md) · [Siguiente: Versiones y SO →](02-deteccion-versiones.md)