# 🏋️ Ejercicio 02: De reconocimiento a acceso

**Tiempo:** 70 min · **Blanco:** tu laboratorio del proyecto final

> ⚖️ Solo el laboratorio autorizado que definiste.

---

## 🎯 Objetivo

Ejecutar las primeras fases: reconocer, enumerar, obtener acceso.

## Paso 1: Reconocimiento y enumeración

```bash
nmap -sC -sV -p- objetivo
# según lo que aparezca: web (ffuf), SMB (nxc), etc.
```

**Responde:**
- ¿Qué servicios y superficie encontraste? Anota todo.

## Paso 2: Analiza la superficie

Según lo hallado: web (semanas 08-11), servicios (semana 06), credenciales por defecto.

**Responde:**
- ¿Cuál es el vector de entrada más prometedor?

## Paso 3: Obtén acceso

Explota el vector (manual o Metasploit, semanas 13-14).

**Responde:**
- ¿Conseguiste una shell? ¿Con qué usuario? Documenta el comando y la evidencia.

## Paso 4: Estabiliza y recolecta

Estabiliza la shell (semana 14) y recolecta (semana 20).

**Responde:**
- ¿Qué información inicial obtuviste del sistema?

## Paso 5: Traza

**Responde:**
- Dibuja la cadena hasta aquí: recon → vector → acceso.

---

## ✅ Al terminar

- [ ] Reconocí y enumeré el objetivo
- [ ] Obtuve acceso inicial
- [ ] Estabilicé y empecé a recolectar

[← Planificación](01-planificacion.md) · [Siguiente: Escalada a dominio →](03-escalada-a-dominio.md)