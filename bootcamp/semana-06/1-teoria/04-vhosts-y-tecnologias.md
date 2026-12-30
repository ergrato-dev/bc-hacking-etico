# 🏠 Virtual hosts y tecnologías web

<img src="../0-assets/04-vhosts.svg" alt="Virtual hosts" width="100%">

---

## 🎯 Objetivos de aprendizaje

- Entender y enumerar hosts virtuales (vhosts)
- Identificar la tecnología de un sitio de forma activa
- Usar nikto para un barrido inicial
- Combinar todo en un inventario de la superficie web

---

## 📚 Un servidor, muchos sitios

Una sola IP puede servir **muchos sitios** distintos. El servidor decide cuál mostrar según la cabecera **Host** de la petición:

```
GET / HTTP/1.1
Host: intranet.empresa.com      <- esto decide qué sitio responde
```

Si visitas la IP directamente ves el sitio por defecto; con el `Host` correcto ves otro. Hay vhosts que **no** están en DNS público: solo se encuentran adivinando el nombre.

---

## 🔍 Vhost fuzzing

Se prueban nombres en la cabecera `Host` contra la misma IP:

```bash
ffuf -u http://10.10.10.10 -H "Host: FUZZ.empresa.com" \
  -w /usr/share/seclists/Discovery/DNS/subdomains-top1million-5000.txt \
  -fs 1234
```

- `-fs 1234`: filtra el tamaño de la respuesta por defecto, para que solo salten los vhosts **distintos**.

```bash
gobuster vhost -u http://10.10.10.10 --domain empresa.com \
  -w /usr/share/seclists/Discovery/DNS/subdomains-top1million-5000.txt \
  --append-domain
```

> 💡 Diferencia clave: la fuerza bruta de **DNS** (semana, teoría 02) pregunta al servidor DNS. El **vhost fuzzing** pregunta al servidor **web** por IP. Encuentran cosas distintas.

Si un vhost solo responde por su nombre, añádelo a `/etc/hosts` para navegarlo:

```bash
echo "10.10.10.10 intranet.empresa.com" | sudo tee -a /etc/hosts
```

---

## 🧱 Identificar tecnologías (activo)

Ahora sí tocamos el objetivo para saber qué corre:

```bash
whatweb http://objetivo
curl -sI http://objetivo        # cabeceras: Server, X-Powered-By, cookies
```

Pistas en las cabeceras:

- `Server: Apache/2.4.41` → versión → CVE (semana 12)
- `X-Powered-By: PHP/7.4` → lenguaje y versión
- `Set-Cookie: PHPSESSID` → PHP; `JSESSIONID` → Java; `ASP.NET_SessionId` → IIS

### El truco del favicon

El hash del favicon identifica muchos productos. Shodan lo indexa:

```bash
curl -s http://objetivo/favicon.ico | md5sum
```

---

## 🩺 nikto: barrido inicial

**nikto** hace un escaneo rápido de problemas conocidos en servidores web:

```bash
nikto -h http://objetivo
```

Reporta: versiones vulnerables, archivos por defecto, cabeceras de seguridad ausentes, métodos HTTP peligrosos (PUT, TRACE). Es **ruidoso** (muy visible en logs), así que es para laboratorios o fases no sigilosas.

---

## 🗂️ El inventario de la superficie web

Al terminar la semana tienes, por cada host:

```
intranet.empresa.com (10.10.10.10)
├── Tecnología: nginx 1.18, PHP 7.4, WordPress 6.1
├── Directorios: /admin (403), /backup (200), /wp-content
├── Archivos: /robots.txt, /config.php.bak (200!)
├── Vhosts: dev.empresa.com, jenkins.empresa.com
└── nikto: XMLRPC habilitado, falta cabecera CSP
```

Esto decide qué atacar en Web Hacking (semanas 08-09).

---

## ✅ Comprueba que entendiste

1. ¿Qué diferencia hay entre fuerza bruta de DNS y vhost fuzzing?
2. ¿Qué cabecera HTTP revela el lenguaje de un sitio?
3. ¿Por qué nikto no sirve para un pentest sigiloso?

[← Enumeración web](03-enumeracion-web.md) · [Ejercicios →](../2-ejercicios/01-host-discovery.md)