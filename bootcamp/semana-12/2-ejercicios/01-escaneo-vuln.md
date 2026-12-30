# 🏋️ Ejercicio 01: Escaneo de vulnerabilidades

**Tiempo:** 60 min · **Blanco:** Metasploitable 2 en red host-only

> ⚖️ Escanea **solo** tus VMs de laboratorio. Un escaneo de vulnerabilidades es ruidoso e intrusivo; nunca contra un tercero.

---

## 🎯 Objetivo

Instalar un escáner y lanzar tu primer escaneo contra una VM vulnerable.

## Paso 1: Elige e instala el escáner

Opción A — **OpenVAS/GVM** (libre, en Kali):

```bash
sudo gvm-setup          # instala y configura (tarda)
sudo gvm-start          # arranca; interfaz en https://127.0.0.1:9392
```

Opción B — **Nessus Essentials** (gratis hasta 16 IP): descarga de Tenable, instala el `.deb`, accede a `https://127.0.0.1:8834`.

## Paso 2: Define el objetivo

Crea un *target* con la IP de tu Metasploitable 2 (`192.168.56.X`).

## Paso 3: Lanza un escaneo básico

- OpenVAS: *Scans → Tasks → New Task → Full and fast*.
- Nessus: *New Scan → Basic Network Scan → Targets*.

**Responde:**
- ¿Cuánto tardó? ¿Cuántos hallazgos por severidad (Critical/High/Medium/Low)?

## Paso 4: Primer vistazo

**Responde:**
- Nombra tres vulnerabilidades «Critical» o «High» y su CVE.
- ¿Reconoces servicios de la semana 07 (vsftpd, Samba, etc.)?

---

## ✅ Al terminar

- [ ] Tengo OpenVAS o Nessus funcionando
- [ ] Lancé un escaneo contra Metasploitable 2
- [ ] Vi los hallazgos agrupados por severidad

[← Teoría](../1-teoria/04-vuln-a-exploit.md) · [Siguiente: Interpretar →](02-interpretar-priorizar.md)