# 🏋️ Ejercicio 04: Cadena completa a SYSTEM

**Tiempo:** 55 min · **Blanco:** sala de Windows PrivEsc de dificultad fácil

---

## 🎯 Objetivo

Escalar de usuario a SYSTEM de principio a fin.

## Paso 1: Entrada

Parte de una shell de usuario sin privilegios.

**Responde:**
- ¿Con qué usuario y privilegios empiezas?

## Paso 2: Enumera y prioriza

winPEAS + PowerUp + `whoami /priv`.

**Responde:**
- ¿Cuál es el vector más prometedor y por qué?

## Paso 3: Escala

Explota el vector (servicio, AlwaysInstallElevated, potato o credencial).

**Responde:**
- ¿Llegaste a SYSTEM o a Administrador? Verifica con `whoami`.

## Paso 4: Si eres admin sin elevar (UAC)

**Responde:**
- ¿Hace falta un UAC bypass? ¿Por qué un admin «sin elevar» no basta?

## Paso 5: La cadena

Crea `cadena-windows.md`: usuario → enumeración → vector → SYSTEM, con el comando de cada paso.

**Responde:**
- ¿Qué configuración correcta habría cortado tu escalada?

---

## ✅ Al terminar

- [ ] Escalé a SYSTEM en una VM completa
- [ ] Entiendo el papel de UAC
- [ ] Documenté la cadena

[← Tokens y credenciales](03-tokens-credenciales.md) · [Proyecto →](../3-proyecto/proyecto-privesc-windows.md)