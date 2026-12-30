# 🏋️ Ejercicio 03: Verificar y depurar falsos positivos

**Tiempo:** 55 min · **Blanco:** Metasploitable 2

---

## 🎯 Objetivo

Confirmar hallazgos reales y descartar falsos positivos.

## Paso 1: Elige un hallazgo verificable

Toma una vulnerabilidad «High» de un servicio concreto (por ejemplo vsftpd 2.3.4 o Samba).

## Paso 2: Verifica con nmap NSE

```bash
nmap --script vuln -p <puerto> 192.168.56.X
nmap --script <script-especifico> -p <puerto> 192.168.56.X
```

**Responde:**
- ¿Confirma nmap la vulnerabilidad que reportó el escáner?

## Paso 3: Busca el exploit

```bash
searchsploit <producto> <version>
```

**Responde:**
- ¿Existe un exploit público? ¿Coincide la versión exacta?

## Paso 4: Comprobación manual

Conéctate al servicio y observa su banner/versión:

```bash
nc 192.168.56.X <puerto>
# o
nmap -sV -p <puerto> 192.168.56.X
```

**Responde:**
- ¿La versión del banner coincide con la del hallazgo? ¿Podría estar parcheada con backports?

## Paso 5: Clasifica

**Responde:**
- De tus hallazgos revisados, ¿cuáles marcas como **confirmados**, cuáles como **potenciales** y cuáles como **falsos positivos**?

---

## ✅ Al terminar

- [ ] Verifiqué un hallazgo con nmap NSE
- [ ] Busqué su exploit y comprobé la versión
- [ ] Clasifiqué en confirmado / potencial / falso positivo

[← Interpretar](02-interpretar-priorizar.md) · [Siguiente: Al exploit →](04-vuln-a-exploit.md)