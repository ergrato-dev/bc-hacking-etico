# 🏋️ Ejercicio 04: Escaneo completo y documentación

**Tiempo:** 55 min · **Blanco:** VM vulnerable local o sala autorizada

---

## 🎯 Objetivo

Ejecutar una estrategia de escaneo por fases y documentar el resultado.

## Paso 1: Descubrir y orientarse

```bash
nmap -sn 192.168.56.0/24               # hosts vivos
sudo nmap -F -T4 192.168.56.X          # escaneo rápido
```

## Paso 2: Todos los puertos TCP

```bash
mkdir -p ~/escaneos && cd ~/escaneos
sudo nmap -sS -p- -T4 -oA full-tcp 192.168.56.X
grep open full-tcp.gnmap
```

**Responde:**
- ¿Cuántos puertos abiertos encontraste con `-p-` que `-F` no mostró?

## Paso 3: UDP (los más comunes)

```bash
sudo nmap -sU --top-ports 20 -oA udp 192.168.56.X
```

**Responde:**
- ¿Algún servicio UDP interesante (DNS 53, SNMP 161)?

## Paso 4: Profundizar en los abiertos

Toma solo los puertos abiertos del paso 2:

```bash
sudo nmap -sV -sC -p 21,22,80,445 -oA deep 192.168.56.X
```

## Paso 5: Documenta el inventario de servicios

Crea `servicios.md` con una tabla: Puerto · Protocolo · Servicio · Versión · Notas (CVE potenciales, acceso anónimo, etc.).

**Responde:**
- ¿Por qué guardaste la salida con `-oA` en cada fase?
- ¿Qué puerto atacarías primero y por qué?

---

## ✅ Al terminar

- [ ] Seguí la estrategia por fases (descubrir, rápido, completo, profundo)
- [ ] Escaneé TCP y UDP, guardando salida con `-oA`
- [ ] Tengo un `servicios.md` con versiones y notas

[← NSE](03-scripts-nse.md) · [Proyecto →](../3-proyecto/proyecto-mapa-servicios.md)