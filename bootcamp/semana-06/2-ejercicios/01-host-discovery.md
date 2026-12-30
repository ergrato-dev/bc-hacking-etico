# 🏋️ Ejercicio 01: Descubrimiento de hosts y wordlists

**Tiempo:** 50 min · **Modo:** activo · **Blanco:** tu laboratorio local

> ⚖️ **Alcance:** solo máquinas de tu laboratorio (red host-only de VirtualBox), `scanme.nmap.org` o salas autorizadas. Nunca una red ajena.

---

## 🎯 Objetivo

Preparar los blancos de práctica, descubrir hosts vivos y conocer SecLists.

## Paso 1: Monta un blanco vulnerable

Levanta una aplicación vulnerable **en tu propia máquina** con Docker (legal, local, desechable):

```bash
# OWASP Juice Shop (web moderna vulnerable)
docker run --rm -d -p 3000:3000 bkimminich/juice-shop:v17.1.1
# DVWA (clásico para practicar)
docker run --rm -d -p 8080:80 vulnerables/web-dvwa:1.9
```

Comprueba:

```bash
curl -sI http://localhost:3000 | head -1
```

## Paso 2: Descubre hosts en tu red de laboratorio

Si tienes VMs (Metasploitable, etc.) en una red host-only:

```bash
sudo arp-scan --localnet
# o
fping -a -g 192.168.56.0/24 2>/dev/null
```

**Responde:**
- ¿Cuántos hosts vivos encontraste?
- ¿Por qué ARP es más fiable que ICMP en una LAN?

## Paso 3: Explora SecLists

```bash
ls /usr/share/seclists/Discovery/DNS/ | head
ls /usr/share/seclists/Discovery/Web-Content/ | head
wc -l /usr/share/seclists/Discovery/Web-Content/common.txt
wc -l /usr/share/seclists/Discovery/DNS/subdomains-top1million-5000.txt
```

Si no está instalado: `sudo apt install seclists`.

**Responde:**
- ¿Cuántas palabras tiene `common.txt`?
- ¿Qué lista usarías para subdominios y cuál para directorios?

---

## ✅ Al terminar

- [ ] Tengo un blanco web vivo en `localhost`
- [ ] Descubrí hosts (o entiendo por qué no hay en mi setup)
- [ ] Sé dónde están las wordlists de SecLists

[← Teoría](../1-teoria/04-vhosts-y-tecnologias.md) · [Siguiente: Subdominios →](02-fuerza-bruta-subdominios.md)