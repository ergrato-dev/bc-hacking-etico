# 🧩 Nmap Scripting Engine (NSE)

<img src="../0-assets/04-nse.svg" alt="NSE" width="100%">

---

## 🎯 Objetivos de aprendizaje

- Entender qué es NSE y sus categorías
- Ejecutar scripts por defecto, por nombre y por categoría
- Usar scripts de enumeración y de vulnerabilidades
- Reconocer los riesgos de los scripts intrusivos

---

## 📚 ¿Qué es NSE?

**NSE** convierte a nmap en una plataforma de automatización. Sus **scripts** (escritos en Lua) hacen desde banner grabbing hasta detectar vulnerabilidades concretas o incluso explotarlas. Vienen cientos preinstalados en `/usr/share/nmap/scripts/`.

```bash
ls /usr/share/nmap/scripts/ | wc -l
ls /usr/share/nmap/scripts/ | grep http | head
```

---

## 🗂️ Categorías de scripts

| Categoría | Qué hace | Riesgo |
| --- | --- | --- |
| `safe` | No afectan al objetivo | Bajo |
| `default` | Los que corren con `-sC`/`-A` | Bajo |
| `discovery` | Enumeran más información | Bajo |
| `auth` | Prueban autenticación | Medio |
| `brute` | Fuerza bruta de credenciales | Alto (ruidoso) |
| `vuln` | Detectan vulnerabilidades conocidas | Medio |
| `exploit` | **Explotan** activamente | Alto (puede romper) |
| `dos` | Pruebas de denegación de servicio | **Peligroso** |

> ⚠️ **Nunca** ejecutes `dos` ni `exploit` fuera de un laboratorio autorizado: pueden tumbar el servicio. Eso viola las reglas de compromiso y puede ser delito.

---

## ▶️ Ejecutar scripts

### Scripts por defecto (`-sC`)

```bash
sudo nmap -sC objetivo
```

Corre la categoría `default`: banners, títulos HTTP, certificados, etc. Combínalo con versiones:

```bash
sudo nmap -sV -sC objetivo
```

### Un script o un patrón concreto

```bash
nmap --script http-title objetivo
nmap --script "http-*" -p 80 objetivo        # todos los http-*
nmap --script "default and safe" objetivo     # combinaciones lógicas
```

### Una categoría entera

```bash
nmap --script vuln objetivo        # busca vulnerabilidades conocidas
nmap --script discovery objetivo
```

### Con argumentos

```bash
nmap --script http-enum --script-args http-enum.basepath=/app/ objetivo
```

---

## 🩺 Scripts útiles por servicio

| Servicio | Script | Qué revela |
| --- | --- | --- |
| HTTP | `http-enum` | Directorios y apps conocidas |
| HTTP | `http-title` | Título de la página |
| SMB | `smb-os-discovery` | SO y nombre del host Windows |
| SMB | `smb-enum-shares` | Carpetas compartidas |
| FTP | `ftp-anon` | Acceso anónimo permitido |
| SSL | `ssl-enum-ciphers` | Cifrados débiles |
| DNS | `dns-zone-transfer` | AXFR (semana 05) |

---

## 🔄 NSE y el resto del arsenal

NSE no reemplaza a herramientas especializadas (ffuf, gobuster, nikto), pero las complementa en un solo pase. Para enumeración web profunda, sigue usando las de la semana 06; para una foto rápida multi-servicio, NSE es imbatible.

---

## ✅ Comprueba que entendiste

1. ¿Qué categorías de NSE **nunca** ejecutarías sin autorización y por qué?
2. ¿Qué diferencia hay entre `-sC` y `--script vuln`?
3. ¿Qué script usarías para ver si un FTP permite acceso anónimo?

[← Detección de servicios](03-deteccion-servicios.md) · [Ejercicios →](../2-ejercicios/01-escaneo-basico.md)