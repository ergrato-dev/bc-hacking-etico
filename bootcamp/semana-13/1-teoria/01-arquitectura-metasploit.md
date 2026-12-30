# 🏗️ Arquitectura de Metasploit

<img src="../0-assets/01-msf-modulos.svg" alt="Módulos de Metasploit" width="100%">

---

## 🎯 Objetivos de aprendizaje

- Entender qué es el Metasploit Framework
- Conocer los tipos de módulo
- Usar msfconsole, la base de datos y workspaces
- Situar Metasploit en el flujo del pentest

---

## 📚 ¿Qué es Metasploit?

**Metasploit Framework** (de Rapid7) es la plataforma de explotación más usada: reúne miles de exploits, payloads y herramientas auxiliares en un flujo coherente. Convierte un hallazgo (semana 12) en acceso, con módulos ya escritos y probados.

La edición **Framework** (libre, en Kali) es la que usas. Hay una Pro comercial con GUI.

---

## 🧩 Los tipos de módulo

| Módulo | Qué hace |
| --- | --- |
| **exploit** | Aprovecha una vulnerabilidad concreta para ejecutar código |
| **payload** | El código que corre tras explotar (shell, Meterpreter) |
| **auxiliary** | Escáneres, fuzzers, fuerza bruta: no explotan, apoyan |
| **post** | Post-explotación: recoger datos, pivotar, persistir |
| **encoder** | Codifica payloads para evadir detección |
| **nop** | Genera instrucciones de relleno |

```
exploit + payload = acceso
auxiliary = reconocimiento y apoyo
post = después del acceso
```

---

## 💻 msfconsole

**msfconsole** es la interfaz principal:

```bash
msfconsole                # arranca
msfconsole -q             # sin el banner
```

Comandos base:

```
help               # ayuda
search <término>   # buscar módulos
use <módulo>       # seleccionar un módulo
info               # detalles del módulo seleccionado
back               # salir del módulo
```

---

## 🗄️ Base de datos y workspaces

Metasploit se integra con **PostgreSQL** para guardar hosts, servicios y hallazgos:

```bash
# En Kali, iniciar la base de datos
sudo msfdb init
# Dentro de msfconsole
db_status                 # ¿conectado?
workspace -a cliente1     # crear un workspace por objetivo
workspace cliente1        # cambiar a él
db_nmap -sV 192.168.56.X  # escanear y guardar en la DB
hosts                     # ver hosts guardados
services                  # ver servicios
```

Los **workspaces** separan el trabajo de cada objetivo o cliente. `db_nmap` corre nmap y guarda el resultado directamente.

---

## 🧭 Metasploit en el flujo del pentest

```
Reconocimiento (sem 05-07) → db_nmap / import
Análisis (sem 12)          → vulnerabilidades y triage
Explotación (sem 13)       → exploit + payload → sesión
Post-explotación (sem 20)  → módulos post, pivoting
```

> 💡 Metasploit acelera, pero no exime de entender. Saber **qué** hace cada módulo y **por qué** funciona es lo que te hace pentester, no operador de botones.

---

## ✅ Comprueba que entendiste

1. ¿Qué diferencia un módulo exploit de uno auxiliary?
2. ¿Para qué sirve un workspace?
3. ¿Qué hace `db_nmap` que un nmap normal no?

[← Volver a la semana](../README.md) · [Siguiente: Flujo de explotación →](02-flujo-explotacion.md)