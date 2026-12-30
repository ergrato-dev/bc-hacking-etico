# 🔎 Detección de servicios y sistema operativo

<img src="../0-assets/03-version-detection.svg" alt="Detección de versiones" width="100%">

---

## 🎯 Objetivos de aprendizaje

- Detectar la versión exacta de cada servicio
- Identificar el sistema operativo del objetivo
- Entender cómo nmap infiere versiones
- Convertir una versión en una búsqueda de vulnerabilidades

---

## 📚 De «puerto abierto» a «qué corre ahí»

Saber que el puerto 80 está abierto no basta. Necesitas: **¿Apache o nginx? ¿Qué versión?** Esa versión te lleva a los CVE (semana 12) y a los exploits (semana 13).

---

## 🏷️ Detección de versiones (`-sV`)

nmap interroga cada puerto abierto y compara la respuesta con su base de *fingerprints*:

```bash
sudo nmap -sV objetivo
```

Salida típica:

```
PORT    STATE SERVICE VERSION
22/tcp  open  ssh     OpenSSH 8.2p1 Ubuntu 4ubuntu0.5
80/tcp  open  http    Apache httpd 2.4.41 ((Ubuntu))
3306/tcp open  mysql   MySQL 5.7.33
```

Cada línea es oro: `OpenSSH 8.2p1`, `Apache 2.4.41`, `MySQL 5.7.33` son búsquedas directas en la NVD.

Control de intensidad:

```bash
sudo nmap -sV --version-intensity 9 objetivo    # más sondas, más preciso, más lento
```

---

## 💻 Detección de sistema operativo (`-O`)

nmap deduce el SO por detalles de la pila TCP/IP (TTL, tamaño de ventana, etc.):

```bash
sudo nmap -O objetivo
```

```
Running: Linux 5.X
OS CPE: cpe:/o:linux:linux_kernel:5
OS details: Linux 5.0 - 5.4
```

No siempre acierta (firewalls y NAT lo despistan), pero orienta: un Windows Server 2012 abre vectores distintos a un Ubuntu.

---

## 🅰️ Escaneo agresivo (`-A`)

`-A` combina versiones, SO, scripts por defecto y traceroute en un solo comando:

```bash
sudo nmap -A objetivo
```

Equivale a `-sV -O -sC --traceroute`. Cómodo pero **ruidoso**: muchas sondas, muy visible.

---

## 🔗 De la versión al exploit

El flujo del pentester:

```
nmap -sV  →  "vsftpd 2.3.4"
             │
             ▼
   searchsploit vsftpd 2.3.4   →  backdoor (CVE conocido)
             │
             ▼
   Metasploit / exploit manual (semanas 13-14)
```

**searchsploit** (base local de Exploit-DB) busca exploits por producto y versión:

```bash
searchsploit apache 2.4.49
searchsploit openssh 8.2
```

> ⚠️ Una versión detectada **no** confirma vulnerabilidad: puede estar parcheada con *backports*. Verifica antes de afirmar (semana 12).

---

## ✅ Comprueba que entendiste

1. ¿Por qué la versión de un servicio es más valiosa que solo saber que el puerto está abierto?
2. ¿Qué incluye `-A` y por qué es ruidoso?
3. ¿Por qué una versión «vulnerable» puede no serlo en realidad?

[← Escaneo con nmap](02-escaneo-con-nmap.md) · [Siguiente: NSE →](04-nse-scripts.md)