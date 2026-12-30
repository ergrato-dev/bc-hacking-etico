# 🌐 Enumeración DNS activa

<img src="../0-assets/02-dns-brute.svg" alt="Fuerza bruta de subdominios" width="100%">

---

## 🎯 Objetivos de aprendizaje

- Descubrir subdominios por fuerza bruta
- Resolver y validar los subdominios encontrados
- Generar permutaciones inteligentes de nombres
- Diferenciar enumeración activa de la pasiva de la semana 05

---

## 📚 Pasiva vs activa, en DNS

- **Pasiva** (semana 05): crt.sh, subfinder. Consultas a terceros.
- **Activa** (ahora): le preguntas **al DNS del objetivo** si existe `dev.empresa.com`, `test.empresa.com`... Cada intento es una consulta DNS real.

La fuerza bruta encuentra subdominios que **no** están en certificados ni en fuentes públicas.

---

## 🔨 Fuerza bruta de subdominios

### gobuster (modo dns)

```bash
gobuster dns -d empresa.com \
  -w /usr/share/seclists/Discovery/DNS/subdomains-top1million-5000.txt \
  -t 50
```

- `-d`: dominio
- `-w`: wordlist de subdominios
- `-t`: hilos (threads)

### dnsenum (todo en uno)

```bash
dnsenum --enum empresa.com -f /usr/share/seclists/Discovery/DNS/subdomains-top1million-5000.txt
```

Hace whois, registros, intento de AXFR y fuerza bruta en un solo comando.

### ffuf sobre el Host (resolución por wordlist)

```bash
ffuf -u http://empresa.com -H "Host: FUZZ.empresa.com" \
  -w /usr/share/seclists/Discovery/DNS/subdomains-top1million-5000.txt -fs 0
```

---

## 🧮 Permutaciones

Las organizaciones nombran por patrones: `app-dev`, `app-prod`, `app-staging`. **gotator** y **dnsgen** generan variantes a partir de lo que ya conoces:

```bash
# A partir de subdominios conocidos, generar permutaciones y resolverlas
echo -e "app\napi\nvpn" | dnsgen - | dnsx -silent
```

**dnsx** resuelve en masa y filtra los que existen de verdad.

---

## ✔️ Validar: ¿existe o es comodín?

Algunos dominios tienen un **comodín** (`*.empresa.com`): **todo** subdominio «resuelve», aunque no exista. Para no ahogarte en falsos positivos:

```bash
# Si un nombre aleatorio resuelve, hay comodín
dig asdf1234random.empresa.com +short
```

Si eso devuelve una IP, filtra por esa IP de comodín o usa herramientas que la detectan solas (`gobuster` avisa, `dnsx -wd`).

---

## 🎯 Del subdominio al objetivo

Cada subdominio validado es un servicio nuevo que enumerar:

```
dev.empresa.com    -> entorno de pruebas, menos protegido
vpn.empresa.com    -> punto de entrada remota
jenkins.empresa.com-> CI, a veces sin auth
admin.empresa.com  -> panel administrativo
```

El siguiente paso es enumerar el **contenido web** de cada uno.

---

## ✅ Comprueba que entendiste

1. ¿Qué encuentra la fuerza bruta de subdominios que crt.sh no?
2. ¿Qué es un comodín DNS y por qué arruina una enumeración?
3. ¿Para qué sirve generar permutaciones de nombres conocidos?

[← Pasivo a activo](01-del-pasivo-al-activo.md) · [Siguiente: Enumeración web →](03-enumeracion-web.md)