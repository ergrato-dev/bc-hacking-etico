# 🌐 Footprinting de DNS y dominios

<img src="../0-assets/02-dns-recon.svg" alt="Reconocimiento DNS" width="100%">

---

## 🎯 Objetivos de aprendizaje

- Consultar la propiedad de un dominio con whois
- Leer los registros DNS y entender qué revela cada uno
- Descubrir subdominios con fuentes pasivas
- Reconocer una transferencia de zona mal configurada

---

## 📚 WHOIS: ¿de quién es el dominio?

**WHOIS** consulta el registro público de un dominio: quién lo registró, cuándo, con qué registrador y qué servidores DNS usa.

```bash
whois empresa.com
```

Datos útiles:

- **Registrant**: organización o persona (hoy casi siempre oculto por privacidad del registrador)
- **Creation / Expiry date**: antigüedad del dominio
- **Name servers**: `ns1.proveedor.com` revela el proveedor de DNS o de hosting
- **Registrar abuse contact**: a quién reportar

Para direcciones IP, `whois` sobre una IP devuelve el **ASN** y el rango que la contiene, es decir, qué bloque de direcciones pertenece a esa organización o proveedor.

---

## 🧭 El sistema DNS en 30 segundos

DNS traduce nombres a direcciones. Cada **registro** cumple un papel:

| Registro | Qué guarda | Por qué importa al pentester |
| --- | --- | --- |
| **A / AAAA** | Nombre → IPv4 / IPv6 | La IP real del servicio |
| **MX** | Servidores de correo | Proveedor de correo, posibles objetivos |
| **NS** | Servidores de nombres | Proveedor de DNS |
| **TXT** | Texto (SPF, DKIM, verificaciones) | Proveedores en uso, políticas de correo |
| **CNAME** | Alias de otro nombre | Servicios de terceros (`.cloudfront.net`, `.github.io`) |
| **SOA** | Datos de la zona | Servidor primario, correo del administrador |

---

## 🔎 Consultar DNS con dig

**dig** es la herramienta estándar para consultar DNS:

```bash
dig empresa.com A +short          # solo la IP
dig empresa.com MX +short         # servidores de correo
dig empresa.com TXT +short        # registros de texto (SPF, verificaciones)
dig empresa.com NS +short         # servidores de nombres
dig empresa.com ANY               # todo lo que el servidor devuelva
```

Alternativas: `host empresa.com`, `nslookup empresa.com`.

### Lo que revela un TXT

```
"v=spf1 include:_spf.google.com include:servicio.com ~all"
```

Este SPF dice que la empresa usa **Google Workspace** para correo y un tercer servicio. Oro puro para un ataque de phishing dirigido.

---

## ⚠️ Transferencia de zona (AXFR)

Un servidor DNS mal configurado permite pedirle **toda** la zona de una vez, es decir, todos sus registros:

```bash
# Primero, los servidores de nombres
dig empresa.com NS +short
# Luego pedir la zona completa a cada uno
dig @ns1.empresa.com empresa.com AXFR
```

Si responde con la lista completa de registros, es una **mala configuración**: expone todos los subdominios internos de golpe. Hoy es raro, pero sigue apareciendo en laboratorios y en infraestructuras antiguas. Pedir AXFR a un servidor de un dominio ajeno **ya es reconocimiento activo**: hazlo solo contra objetivos autorizados.

---

## 🧩 Descubrir subdominios de forma pasiva

Los subdominios son puertas que la organización olvida. Fuentes **pasivas** (no tocan el objetivo):

- **Certificate Transparency** (`crt.sh`): cada certificado TLS emitido queda en logs públicos. Buscar un dominio ahí revela subdominios que ni aparecen en DNS público.

```bash
curl -s 'https://crt.sh/?q=%25.empresa.com&output=json' | jq -r '.[].name_value' | sort -u
```

- **Buscadores**: `site:empresa.com` en Google o Bing.
- **Fuentes agregadas**: `subfinder`, `amass` en modo pasivo, que consultan decenas de APIs públicas.

```bash
subfinder -d empresa.com -silent
amass enum -passive -d empresa.com
```

La enumeración por **fuerza bruta** de subdominios (probar `dev.`, `test.`, `vpn.`...) sí toca el DNS del objetivo: es activa y la verás en la semana 06.

---

## ✅ Comprueba que entendiste

1. ¿Qué proveedor de correo delata un registro MX o SPF?
2. ¿Por qué Certificate Transparency revela subdominios sin tocar el objetivo?
3. ¿Qué significa que un servidor permita AXFR y por qué es un hallazgo?

[← OSINT](01-que-es-osint.md) · [Siguiente: OSINT de personas →](03-osint-personas.md)