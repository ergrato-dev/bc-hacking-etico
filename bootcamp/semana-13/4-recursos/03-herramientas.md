# 🛠️ Herramientas - Semana 13

## Metasploit

---

## 🧰 Framework

| Herramienta | Instalación | Uso |
| --- | --- | --- |
| **msfconsole** | preinstalado en Kali | Interfaz principal |
| **msfvenom** | preinstalado en Kali | Generar payloads |
| **msfdb** | preinstalado en Kali | Base de datos (PostgreSQL) |

## 📋 Comandos de referencia

| Objetivo | Comando |
| --- | --- |
| Buscar módulo | `search <término>` |
| Seleccionar | `use <módulo>` |
| Ver opciones | `show options` |
| Configurar | `set RHOSTS / LHOST / PAYLOAD` |
| Lanzar | `exploit` o `run` |
| Sesiones | `sessions`, `sessions -i N` |
| Escanear y guardar | `db_nmap -sV <ip>` |
| Workspace | `workspace -a <nombre>` |

## 🐚 Meterpreter

| Comando | Uso |
| --- | --- |
| `sysinfo`, `getuid` | Información |
| `download`/`upload` | Transferir archivos |
| `shell` | Shell del sistema |
| `migrate <pid>` | Migrar de proceso |
| `hashdump` | Volcar hashes |

## 🎯 Blancos (laboratorio)

| Blanco | Nota |
| --- | --- |
| **Metasploitable 2** | VM clásica para practicar |
| **TryHackMe / HackTheBox** | Salas autorizadas |

---

<p align="center">
  <a href="02-videos.md">← Documentación</a> |
  <a href="../5-glosario/glosario-metasploit.md">Glosario →</a>
</p>