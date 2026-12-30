# 🎯 Fundamentos del escaneo de puertos

<img src="../0-assets/01-estados-puertos.svg" alt="Estados de puertos" width="100%">

---

## 🎯 Objetivos de aprendizaje

- Entender qué es un puerto y sus estados
- Conocer el *three-way handshake* de TCP
- Diferenciar los tipos de escaneo principales
- Elegir el escaneo adecuado según el objetivo

---

## 📚 ¿Qué es escanear puertos?

Un **puerto** es un número (0-65535) donde un servicio escucha. El puerto 80 suele ser HTTP; el 22, SSH; el 443, HTTPS. **Escanear** es preguntarle a cada puerto si hay alguien escuchando.

Tras la enumeración de la semana 06 (DNS, web), el escaneo de puertos revela **todos** los servicios de un host, no solo los web.

---

## 🚦 Estados de un puerto

nmap clasifica cada puerto en uno de estos estados:

| Estado | Significa |
| --- | --- |
| **open** | Un servicio acepta conexiones. ¡El objetivo! |
| **closed** | Responde, pero no hay servicio escuchando |
| **filtered** | Un firewall bloquea; nmap no sabe si está abierto |
| **unfiltered** | Accesible pero nmap no determina si está abierto |
| **open\|filtered** | nmap no distingue (típico en UDP) |

Un host con muchos puertos `filtered` delata un firewall. Uno con `closed` está vivo pero sin ese servicio.

---

## 🤝 El three-way handshake de TCP

TCP abre una conexión en tres pasos:

```
Cliente  ──SYN──►      Servidor      "quiero hablar"
Cliente  ◄─SYN/ACK─     Servidor      "ok, hablemos"
Cliente  ──ACK──►      Servidor      "confirmado"
```

Los escaneos aprovechan este intercambio de formas distintas.

---

## 🔬 Tipos de escaneo

### SYN scan (`-sS`) — el predeterminado

Envía SYN, espera la respuesta y **no** completa el handshake (manda RST). Rápido y algo sigiloso. Requiere privilegios de root.

```bash
sudo nmap -sS objetivo
```

- SYN/ACK de vuelta → **open**
- RST de vuelta → **closed**
- Sin respuesta → **filtered**

### Connect scan (`-sT`)

Completa el handshake usando la pila del sistema. No necesita root, pero es más lento y **muy** visible en logs.

```bash
nmap -sT objetivo
```

### UDP scan (`-sU`)

UDP no tiene handshake, así que es lento y ambiguo. Pero servicios clave (DNS 53, SNMP 161, DHCP) son UDP.

```bash
sudo nmap -sU --top-ports 20 objetivo
```

### Ping scan (`-sn`)

Solo descubre hosts vivos, sin escanear puertos (host discovery de la semana 06).

```bash
nmap -sn 192.168.56.0/24
```

---

## 🧱 Cuando hay firewall: `-Pn`

Si el objetivo no responde a ping pero sabes que está vivo, salta el descubrimiento:

```bash
nmap -Pn objetivo
```

> 💡 `-Pn` es casi obligatorio contra servidores en internet, que suelen bloquear ICMP.

---

## ✅ Comprueba que entendiste

1. ¿Qué diferencia hay entre un puerto `closed` y uno `filtered`?
2. ¿Por qué `-sS` necesita root y `-sT` no?
3. ¿Cuándo usarías `-Pn`?

[← Volver a la semana](../README.md) · [Siguiente: Escaneo con nmap →](02-escaneo-con-nmap.md)