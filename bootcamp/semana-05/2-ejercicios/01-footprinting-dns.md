# 🏋️ Ejercicio 01: Footprinting de DNS

**Tiempo:** 60 min · **Modo:** 100 % pasivo · **Herramientas:** `whois`, `dig`, `curl`, `jq`

> ⚖️ **Alcance:** usa únicamente los dominios indicados (de demostración o autorizados para enseñanza) o un dominio **tuyo**. No consultes AXFR contra dominios de terceros.

---

## 🎯 Objetivo

Construir el mapa DNS de un dominio usando solo fuentes públicas.

Crea tu carpeta de trabajo:

```bash
mkdir -p ~/osint/example && cd ~/osint/example
```

## Paso 1: WHOIS

```bash
whois example.com | tee whois.txt
```

**Responde:**
- ¿Qué servidores de nombres (NS) usa?
- ¿Cuándo se creó el dominio?
- ¿Qué organización figura como registrante?

## Paso 2: Registros DNS

```bash
dig example.com A +short
dig example.com MX +short
dig example.com NS +short
dig example.com TXT +short
```

**Responde:**
- ¿Cuál es la IP del dominio?
- Si hay un registro SPF (`v=spf1...`), ¿qué proveedor de correo revela?

## Paso 3: Subdominios por Certificate Transparency

```bash
curl -s 'https://crt.sh/?q=%25.github.com&output=json' \
  | jq -r '.[].name_value' | sed 's/\*\.//g' | sort -u | tee subdominios.txt
wc -l subdominios.txt
```

**Responde:**
- ¿Cuántos subdominios únicos encontraste?
- ¿Alguno sugiere un entorno interno o de pruebas (`dev`, `staging`, `vpn`, `admin`)?

## Paso 4: Transferencia de zona (laboratorio autorizado)

El dominio `zonetransfer.me` (de DigiNinja) existe **para practicar AXFR legalmente**.

```bash
dig zonetransfer.me NS +short
dig @nsztm1.digi.ninja zonetransfer.me AXFR
```

**Responde:**
- ¿Cuántos registros devolvió la transferencia?
- Nombra tres subdominios que descubriste y por qué serían interesantes en un pentest.
- ¿Por qué esto es una **mala configuración** del servidor DNS?

## Paso 5: Documenta

Escribe `mapa-dns.md` con: dominio, IP(s), servidores de correo, proveedor de DNS, subdominios encontrados y método usado para cada dato.

---

## ✅ Al terminar

- [ ] Tengo `whois.txt` y `subdominios.txt`
- [ ] Logré una transferencia de zona en `zonetransfer.me`
- [ ] Mi `mapa-dns.md` dice **cómo** obtuve cada dato

[← Teoría](../1-teoria/04-infraestructura-tecnologias.md) · [Siguiente: Google dorking →](02-google-dorking-theharvester.md)