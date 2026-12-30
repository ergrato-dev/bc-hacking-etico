# 🛠️ Herramientas - Semana 15

## Ataques a credenciales

---

## 🔨 Cracking offline

| Herramienta | Instalación | Uso |
| --- | --- | --- |
| **hashcat** | preinstalado en Kali | Cracking por GPU |
| **John the Ripper** | preinstalado en Kali | Cracking, detecta formatos |
| **hashid** | `apt install hashid` | Identificar hashes |
| **unshadow** | parte de John | Combinar passwd+shadow |

## 🌐 Ataques online

| Herramienta | Instalación | Uso |
| --- | --- | --- |
| **hydra** | preinstalado en Kali | Fuerza bruta multiprotocolo |
| **medusa** | preinstalado en Kali | Paralelismo |
| **ncrack** | preinstalado en Kali | RDP/SSH |
| **NetExec (nxc)** | `pipx install netexec` | SMB, spraying en dominios |

## 🎭 Robo y reutilización

| Herramienta | Instalación | Uso |
| --- | --- | --- |
| **impacket** | `pipx install impacket` | secretsdump, psexec, PtH |
| **responder** | preinstalado en Kali | Envenenamiento LLMNR/NBT-NS |
| **mimikatz** | en el objetivo Windows | Extraer de LSASS |

## 📝 Wordlists

| Herramienta | Uso |
| --- | --- |
| **cewl** | Palabras del sitio web del objetivo |
| **crunch** | Combinaciones por patrón |
| **rules** | `/usr/share/hashcat/rules/best64.rule` |

---

<p align="center">
  <a href="02-videos.md">← Documentación</a> |
  <a href="../5-glosario/glosario-credenciales.md">Glosario →</a>
</p>