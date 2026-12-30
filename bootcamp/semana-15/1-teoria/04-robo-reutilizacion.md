# 🎭 Robo y reutilización de credenciales

<img src="../0-assets/04-pth.svg" alt="Pass-the-hash" width="100%">

---

## 🎯 Objetivos de aprendizaje

- Volcar credenciales de un sistema comprometido
- Entender pass-the-hash y pass-the-ticket
- Conocer el envenenamiento LLMNR/NBT-NS
- Generar wordlists dirigidas

---

## 📚 No siempre hace falta crackear

A veces el hash sirve **tal cual**, sin crackearlo. Y a veces la contraseña está en **texto claro** en memoria. El robo y la reutilización suelen ser más rápidos que el cracking.

---

## 🗄️ Volcar credenciales

Tras comprometer un sistema (semanas 13-14):

| Fuente | Herramienta |
| --- | --- |
| `/etc/shadow` (Linux) | lectura directa (con root) |
| SAM (Windows local) | `secretsdump`, Meterpreter `hashdump` |
| LSASS (memoria Windows) | **Mimikatz**, `secretsdump`, `lsassy` |
| NTDS.dit (dominio) | `secretsdump` contra el DC (semana 19) |

**Mimikatz** es la herramienta clásica para extraer de la memoria de Windows contraseñas en texto, hashes NTLM y tickets Kerberos.

> ⚠️ Mimikatz y el volcado de LSASS son detectados por los EDR modernos. Son técnicas potentes **y** muy vigiladas.

---

## 🎫 Pass-the-hash (PtH)

NTLM tiene un fallo de diseño: para autenticarte **basta el hash**, no la contraseña. Si robas el hash NTLM, te autenticas **sin crackearlo**:

```bash
# Con el hash NTLM, no la contraseña
nxc smb 192.168.56.X -u administrador -H <hash_ntlm>
impacket-psexec administrador@192.168.56.X -hashes :<hash_ntlm>
```

Por eso un hash NTLM robado es tan valioso: es acceso directo. **Pass-the-ticket** es el equivalente con tickets Kerberos (semana 19).

---

## 📡 Envenenamiento LLMNR/NBT-NS

En redes Windows, cuando un equipo no resuelve un nombre por DNS, pregunta a **toda la red** por LLMNR/NBT-NS. Un atacante responde «yo soy ese servidor» y la víctima le envía su **hash NetNTLM** al intentar autenticarse:

```bash
# Responder captura hashes de la red
sudo responder -I eth0
```

Los hashes capturados se crackean (teoría 02) o se **retransmiten** (NTLM relay) a otro servicio. Es una de las técnicas más efectivas en pentest interno.

---

## 📝 Wordlists dirigidas

Una wordlist genérica (rockyou) no siempre basta. Genera una **a medida** del objetivo:

```bash
# cewl: palabras del sitio web de la empresa
cewl -d 2 -m 5 https://empresa.com -w palabras.txt

# crunch: todas las combinaciones de un patrón
crunch 8 8 -t Empresa@%% -o claves.txt

# combinar con reglas de hashcat para mutar
```

Añade el nombre de la empresa, la ciudad, el año, el equipo de fútbol local: las contraseñas humanas son predecibles.

---

## 🔗 Cierre

```
15 Ataques a credenciales → obtener y usar credenciales
16-17 Escalada            → de usuario a root/admin (usa estas credenciales)
18-19 Active Directory    → PtH, Kerberos y robo de credenciales a escala
```

---

## ✅ Comprueba que entendiste

1. ¿Por qué un hash NTLM robado da acceso sin crackearlo?
2. ¿Cómo captura Responder hashes de la red?
3. ¿Por qué una wordlist dirigida supera a una genérica?

[← Ataques online](03-ataques-online.md) · [Ejercicios →](../2-ejercicios/01-cracking.md)