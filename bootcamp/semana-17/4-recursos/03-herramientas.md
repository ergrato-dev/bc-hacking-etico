# 🛠️ Herramientas - Semana 17

## Escalada de privilegios en Windows

---

## 🔎 Enumeración

| Herramienta | Uso |
| --- | --- |
| **winPEAS** | Enumeración exhaustiva |
| **PowerUp** | Comprobaciones vía PowerShell |
| **Seatbelt** / **SharpUp** | Recolección en C# |
| **accesschk** (Sysinternals) | Permisos de servicios y archivos |
| **wesng** | Exploits de parches faltantes |

## 🥔 Escalada por tokens

| Herramienta | Uso |
| --- | --- |
| **PrintSpoofer** | SeImpersonate → SYSTEM (Win10/2019+) |
| **JuicyPotato** | SeImpersonate (Windows antiguos) |
| **GodPotato / RoguePotato** | Según el entorno |

## 📋 Comandos manuales clave

| Objetivo | Comando |
| --- | --- |
| Identidad y privilegios | `whoami /all`, `whoami /priv` |
| Sistema y parches | `systeminfo` |
| Rutas sin comillas | `wmic service get name,pathname,startmode` |
| AlwaysInstallElevated | `reg query ...\Installer /v AlwaysInstallElevated` |
| Credenciales | `cmdkey /list`, `Unattend.xml` |
| Volcar hashes | `reg save HKLM\SAM`, `reg save HKLM\SYSTEM` |

---

<p align="center">
  <a href="02-videos.md">← Documentación</a> |
  <a href="../5-glosario/glosario-privesc-windows.md">Glosario →</a>
</p>