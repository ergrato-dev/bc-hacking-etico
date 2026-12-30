# 🏋️ Ejercicio 03: Nmap Scripting Engine

**Tiempo:** 60 min · **Blanco:** `scanme.nmap.org` y VM vulnerable local

> ⚖️ **No** ejecutes scripts de las categorías `exploit` ni `dos` fuera de tu laboratorio. Pueden romper el servicio.

---

## 🎯 Objetivo

Usar NSE para enumerar servicios y detectar vulnerabilidades conocidas.

## Paso 1: Explora los scripts disponibles

```bash
ls /usr/share/nmap/scripts/ | wc -l
ls /usr/share/nmap/scripts/ | grep -E 'http|smb|ftp' | head
```

## Paso 2: Scripts por defecto

```bash
sudo nmap -sV -sC scanme.nmap.org
```

**Responde:**
- ¿Qué añadieron los scripts por defecto (título HTTP, etc.)?

## Paso 3: Un script concreto

```bash
nmap --script http-title -p 80 scanme.nmap.org
nmap --script "http-*" -p 80 scanme.nmap.org
```

**Responde:**
- ¿Qué título devuelve la web de scanme?

## Paso 4: Categoría vuln (en tu laboratorio)

Contra una VM vulnerable **local** (Metasploitable 2, por ejemplo):

```bash
sudo nmap -sV --script vuln 192.168.56.X
```

**Responde:**
- ¿Reportó alguna vulnerabilidad conocida? ¿Con qué CVE?

## Paso 5: Enumeración de un servicio

Si tu VM tiene SMB o FTP:

```bash
nmap --script ftp-anon -p 21 192.168.56.X
nmap --script smb-os-discovery,smb-enum-shares -p 445 192.168.56.X
```

**Responde:**
- ¿El FTP permite acceso anónimo? ¿Qué comparte el SMB?

---

## ✅ Al terminar

- [ ] Corrí scripts por defecto, por nombre y por categoría
- [ ] Usé `--script vuln` en mi laboratorio
- [ ] Enumeré un servicio concreto con NSE

[← Versiones y SO](02-deteccion-versiones.md) · [Siguiente: Estrategia completa →](04-escaneo-completo.md)