# 🛠️ Herramientas - Semana 18

## Active Directory I: enumeración

---

## 🔎 Enumeración

| Herramienta | Uso |
| --- | --- |
| **NetExec (nxc)** | Enumeración SMB/LDAP, users, groups, shares |
| **enum4linux-ng** | Enumeración SMB/RPC |
| **rpcclient** | Consultas RPC manuales |
| **ldapsearch** | Consultas LDAP directas |
| **Impacket** (GetUserSPNs, GetNPUsers) | Kerberoasting/AS-REP (identificación) |

## 🩸 Grafo de ataque

| Herramienta | Uso |
| --- | --- |
| **BloodHound CE** | Visualiza caminos a Domain Admin |
| **SharpHound** | Recolector desde Windows |
| **bloodhound-python** | Recolector desde Linux |

## 📋 Comandos clave

| Objetivo | Comando |
| --- | --- |
| Puertos del DC | `nmap -p 88,389,445,636,3268 DC_IP` |
| Usuarios (con creds) | `nxc smb DC_IP -u u -p p --users` |
| Sesión nula | `nxc smb DC_IP -u '' -p ''` |
| SPN | `impacket-GetUserSPNs -dc-ip DC_IP dom/u:p` |
| Recolectar BloodHound | `bloodhound-python -u u -p p -d dom -ns DC_IP -c all` |

---

<p align="center">
  <a href="02-videos.md">← Documentación</a> |
  <a href="../5-glosario/glosario-ad.md">Glosario →</a>
</p>