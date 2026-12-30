# 🛠️ Herramientas - Semana 19

## Active Directory II: ataques y mitigación

---

## 🔥 Roasting

| Herramienta | Uso |
| --- | --- |
| **impacket-GetUserSPNs** | Kerberoasting |
| **impacket-GetNPUsers** | AS-REP roasting |
| **hashcat** | Crackear TGS (13100) y AS-REP (18200) |

## ↔️ Movimiento lateral

| Herramienta | Uso |
| --- | --- |
| **NetExec (nxc)** | ¿Dónde sirven las credenciales? (Pwn3d!) |
| **evil-winrm** | Shell por WinRM |
| **impacket-wmiexec / psexec** | Ejecución remota |
| **chisel / ligolo-ng** | Pivoting |

## 👑 Dominio

| Herramienta | Uso |
| --- | --- |
| **impacket-secretsdump** | DCSync; volcar hashes del dominio |
| **impacket-ticketer** | Golden/Silver Ticket |
| **impacket-lookupsid** | SID del dominio |

## 📋 Modos hashcat

| Hash | Modo |
| --- | --- |
| TGS (Kerberoast) | 13100 |
| AS-REP | 18200 |
| NTLM | 1000 |

---

<p align="center">
  <a href="02-videos.md">← Documentación</a> |
  <a href="../5-glosario/glosario-ad-ataques.md">Glosario →</a>
</p>