# 🏋️ Ejercicio 04: Encadenar vulnerabilidades

**Tiempo:** 55 min · **Blanco:** una VM de VulnHub/TryHackMe de dificultad fácil

---

## 🎯 Objetivo

Comprometer un objetivo encadenando varias vulnerabilidades, sin Metasploit.

## Paso 1: Reconocimiento

Aplica lo de las semanas 05-07 sobre la VM:

```bash
nmap -sV -sC -p- 192.168.56.X
```

**Responde:**
- ¿Qué servicios y versiones hay? ¿Qué web expone?

## Paso 2: Enumeración web

```bash
whatweb http://192.168.56.X
ffuf -u http://192.168.56.X/FUZZ -w /usr/share/seclists/Discovery/Web-Content/common.txt
```

**Responde:**
- ¿Qué rutas o archivos interesantes hallaste?

## Paso 3: Punto de entrada

Busca el primer fallo explotable (credenciales por defecto, LFI, carga, inyección, un CVE del servicio).

**Responde:**
- ¿Cuál fue tu punto de entrada y por qué?

## Paso 4: Obtén la shell

Convierte el punto de entrada en una reverse shell estable.

**Responde:**
- ¿Qué usuario obtuviste? ¿Qué podrías hacer para escalar (semana 16)?

## Paso 5: Documenta la cadena

Crea `cadena.md`: reconocimiento → enumeración → punto de entrada → shell, con el comando de cada paso.

**Responde:**
- ¿Qué fallo, corregido, habría cortado toda la cadena?

---

## ✅ Al terminar

- [ ] Reconocí y enumeré la VM
- [ ] Encontré un punto de entrada y obtuve shell
- [ ] Documenté la cadena completa sin Metasploit

[← Web a RCE](03-web-a-rce.md) · [Proyecto →](../3-proyecto/proyecto-explotacion-manual.md)