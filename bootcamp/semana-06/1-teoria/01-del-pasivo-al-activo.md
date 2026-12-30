# 🔀 Del reconocimiento pasivo al activo

<img src="../0-assets/01-pasivo-activo.svg" alt="Pasivo vs activo" width="100%">

---

## 🎯 Objetivos de aprendizaje

- Entender qué cambia al pasar a reconocimiento activo
- Descubrir hosts vivos en una red
- Conocer las listas de palabras (*wordlists*) y por qué importan
- Ser consciente de la huella que deja cada acción

---

## 📚 Cruzar la línea

En la semana 05 nunca tocaste al objetivo. Ahora **sí** le envías paquetes. Esto cambia tres cosas:

1. **Dejas huella**: cada consulta aparece en los logs del objetivo (firewall, IDS, servidor).
2. **Puedes ser bloqueado**: un WAF o un IPS puede cortar tu IP.
3. **Necesitas autorización explícita**: el reconocimiento activo **ya es** tocar un sistema ajeno. Fuera de un alcance autorizado, es acceso abusivo (Ley 1273 de 2009, art. 269A).

> ⚠️ A partir de aquí, **solo** contra tus máquinas de laboratorio, `scanme.nmap.org` o salas de TryHackMe/HackTheBox. Nunca contra un dominio real sin permiso escrito.

---

## 🔦 Descubrimiento de hosts (host discovery)

Antes de enumerar servicios, averigua **qué máquinas están vivas** en un rango.

| Técnica | Cómo | Cuándo |
| --- | --- | --- |
| **ICMP (ping)** | `ping`, `fping` | Red local; muchos firewalls lo bloquean |
| **ARP** | `arp-scan` | Misma red local (LAN); muy fiable |
| **TCP/UDP a puertos comunes** | nmap `-sn`/`-PS` | Cuando ICMP está filtrado |

```bash
# Hosts vivos en una subred local por ARP
sudo arp-scan --localnet

# Barrido con fping
fping -a -g 192.168.56.0/24 2>/dev/null
```

El escaneo de **puertos** y servicios con nmap es la semana 07. Esta semana nos concentramos en **DNS, contenido web y hosts virtuales**.

---

## 📖 Las wordlists: el motor de la enumeración

La enumeración activa es, en gran parte, **probar nombres de una lista** contra el objetivo: subdominios, directorios, archivos, usuarios. La calidad de la lista define el resultado.

**SecLists** es la colección estándar, preinstalada en Kali:

```bash
ls /usr/share/seclists/
# Discovery/DNS/            -> subdominios
# Discovery/Web-Content/    -> directorios y archivos
# Usernames/  Passwords/    -> credenciales (semana 15)
```

Listas útiles para esta semana:

- `Discovery/DNS/subdomains-top1million-5000.txt` (subdominios)
- `Discovery/Web-Content/common.txt` (directorios comunes)
- `Discovery/Web-Content/directory-list-2.3-medium.txt` (más exhaustiva)

> 💡 Lista pequeña = rápido pero incompleto. Lista grande = lento pero más cobertura. Empieza pequeña, amplía si hace falta.

---

## 👣 Tu huella y cómo medirla

Cada herramienta tiene un ritmo. Miles de peticiones por segundo:

- Saturan servicios frágiles (riesgo de tumbar algo: viola las reglas de compromiso).
- Disparan alertas de IDS/WAF.

Controla el ritmo:

```bash
ffuf -u http://objetivo/FUZZ -w lista.txt -rate 50 -t 10
gobuster dir -u http://objetivo -w lista.txt --delay 100ms
```

En un pentest sigiloso (semana 20) esto importa mucho. En un laboratorio, puedes ir rápido.

---

## ✅ Comprueba que entendiste

1. ¿Por qué el reconocimiento activo exige autorización y el pasivo (casi siempre) no?
2. ¿Qué técnica de descubrimiento de hosts funciona aunque ICMP esté bloqueado en la LAN?
3. ¿Qué compromiso hay entre una wordlist pequeña y una grande?

[← Volver a la semana](../README.md) · [Siguiente: Enumeración DNS →](02-enumeracion-dns.md)