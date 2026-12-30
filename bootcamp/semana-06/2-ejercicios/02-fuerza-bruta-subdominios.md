# 🏋️ Ejercicio 02: Fuerza bruta de subdominios

**Tiempo:** 55 min · **Modo:** activo · **Blanco:** sala de TryHackMe o dominio autorizado

> ⚖️ La fuerza bruta de DNS envía consultas reales. Hazla **solo** contra un dominio tuyo o una sala autorizada (por ejemplo, una room de TryHackMe de enumeración).

---

## 🎯 Objetivo

Descubrir subdominios por fuerza bruta y validarlos.

## Paso 1: gobuster dns

```bash
gobuster dns -d DOMINIO_AUTORIZADO \
  -w /usr/share/seclists/Discovery/DNS/subdomains-top1million-5000.txt \
  -t 50 -o subdominios-gobuster.txt
```

**Responde:**
- ¿Cuántos subdominios encontró?
- ¿Alguno sugiere entorno interno (`dev`, `test`, `admin`, `vpn`)?

## Paso 2: Compara con la fuente pasiva

Recuerda crt.sh de la semana 05:

```bash
curl -s 'https://crt.sh/?q=%25.DOMINIO_AUTORIZADO&output=json' | jq -r '.[].name_value' | sort -u > subdominios-crtsh.txt
comm -13 <(sort subdominios-crtsh.txt) <(sort subdominios-gobuster.txt)
```

**Responde:**
- ¿La fuerza bruta encontró subdominios que **no** estaban en crt.sh? ¿Cuáles?

## Paso 3: Detecta comodín

```bash
dig asdf1q2w3e4r.DOMINIO_AUTORIZADO +short
```

**Responde:**
- ¿Devolvió una IP? Si sí, hay comodín: ¿cómo afecta a tus resultados?

## Paso 4: Valida y resuelve

```bash
# Resuelve cada subdominio a su IP
while read sub; do echo "$sub -> $(dig +short $sub | tail -1)"; done < <(cut -d' ' -f2 subdominios-gobuster.txt)
```

---

## ✅ Al terminar

- [ ] Ejecuté gobuster dns y guardé la salida
- [ ] Comparé con crt.sh y entiendo la diferencia activo/pasivo
- [ ] Sé detectar un comodín DNS

[← Host discovery](01-host-discovery.md) · [Siguiente: Directorios web →](03-enumeracion-directorios.md)