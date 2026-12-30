# 🛠️ Herramientas - Semana 20

## Post-explotación

---

## 🔀 Pivoting

| Herramienta | Uso |
| --- | --- |
| **ligolo-ng** | Pivoting moderno con interfaz virtual |
| **chisel** | Túnel sobre HTTP/WebSocket |
| **proxychains-ng** | Enrutar cualquier herramienta por el túnel |
| **ssh -D / -L / -R** | Redirección de puertos nativa |

## 🔗 Persistencia (y su detección)

| Herramienta/Mecanismo | Uso |
| --- | --- |
| **schtasks / cron** | Tareas programadas |
| **registro Run** | Autoarranque en Windows |
| **systemd** | Servicios en Linux |
| **Autoruns** (Sysinternals) | Detectar persistencia en Windows |

## 📤 Transferencia

| Herramienta | Uso |
| --- | --- |
| **netcat / socat** | Transferir por TCP |
| **python3 -m http.server** | Servir archivos |
| **scp / curl / wget** | Copiar por canales estándar |

## 📋 Comandos clave

| Objetivo | Comando |
| --- | --- |
| SOCKS por SSH | `ssh -D 1080 user@pivote` |
| chisel SOCKS inverso | `chisel server -p 8000 --reverse` |
| nmap por proxy | `proxychains nmap -sT -Pn red` |

---

<p align="center">
  <a href="02-videos.md">← Documentación</a> |
  <a href="../5-glosario/glosario-postexplotacion.md">Glosario →</a>
</p>