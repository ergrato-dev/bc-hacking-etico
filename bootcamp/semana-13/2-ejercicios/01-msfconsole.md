# 🏋️ Ejercicio 01: msfconsole y la base de datos

**Tiempo:** 50 min · **Blanco:** Metasploitable 2 en red host-only

> ⚖️ Solo tus VMs de laboratorio o salas autorizadas.

---

## 🎯 Objetivo

Manejar msfconsole, la base de datos y los workspaces.

## Paso 1: Arranca la base de datos

```bash
sudo msfdb init
msfconsole -q
```

Dentro:

```
db_status
```

**Responde:**
- ¿Está conectada la base de datos?

## Paso 2: Workspace

```
workspace -a metasploitable
workspace metasploitable
```

## Paso 3: Escanea y guarda

```
db_nmap -sV 192.168.56.X
hosts
services
```

**Responde:**
- ¿Cuántos servicios guardó? ¿Coinciden con la semana 07?

## Paso 4: Busca módulos

```
search vsftpd
search type:exploit platform:unix samba
search cve:2007 type:exploit
```

**Responde:**
- ¿Cuántos exploits hay para vsftpd? ¿Y para Samba?

## Paso 5: Inspecciona un módulo

```
use exploit/unix/ftp/vsftpd_234_backdoor
info
show options
```

**Responde:**
- ¿Qué opciones requiere? ¿Qué payloads admite?

---

## ✅ Al terminar

- [ ] msfconsole con la base de datos conectada
- [ ] Escaneé y guardé servicios con db_nmap
- [ ] Busqué e inspeccioné módulos

[← Teoría](../1-teoria/04-msfvenom-auxiliares.md) · [Siguiente: Explotar →](02-explotar-metasploitable.md)