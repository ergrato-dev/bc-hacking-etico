# 🏋️ Ejercicio 02: Detección de versiones y SO

**Tiempo:** 55 min · **Blanco:** `scanme.nmap.org` y laboratorio local

---

## 🎯 Objetivo

Identificar servicios, versiones y sistema operativo, y convertirlos en búsqueda de exploits.

## Paso 1: Detección de versiones

```bash
sudo nmap -sV scanme.nmap.org
```

**Responde:**
- ¿Qué versión exacta reporta para SSH y para HTTP?

## Paso 2: Intensidad

```bash
sudo nmap -sV --version-intensity 9 scanme.nmap.org
```

**Responde:**
- ¿Cambió la precisión respecto al paso 1?

## Paso 3: Sistema operativo

```bash
sudo nmap -O scanme.nmap.org
```

**Responde:**
- ¿Qué familia de SO deduce? ¿Con qué nivel de certeza?

## Paso 4: Escaneo agresivo

```bash
sudo nmap -A scanme.nmap.org
```

**Responde:**
- ¿Qué información extra da `-A` frente a `-sV`? ¿Por qué es más ruidoso?

## Paso 5: De la versión al exploit

Toma una versión que hayas detectado (por ejemplo la de SSH) y:

```bash
searchsploit openssh 8.2
searchsploit apache 2.4
```

**Responde:**
- ¿Aparecen exploits? ¿Por qué un resultado de searchsploit **no** confirma todavía que el objetivo sea vulnerable?

---

## ✅ Al terminar

- [ ] Detecté versiones exactas con `-sV`
- [ ] Deduje el SO con `-O`
- [ ] Busqué exploits con searchsploit y sé que hay que verificar

[← Escaneo básico](01-escaneo-basico.md) · [Siguiente: NSE →](03-scripts-nse.md)