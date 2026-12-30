# 📖 Glosario - Ataques a credenciales

## Términos de cracking y robo de credenciales

---

## /

### /etc/shadow

Archivo de Linux con los hashes de las contraseñas.

---

## B

### bcrypt / Argon2

Funciones de hashing lentas y con salt, diseñadas para resistir la fuerza bruta.

---

## C

### cewl

Herramienta que genera una wordlist con las palabras de un sitio web.

### Credential stuffing

Probar credenciales filtradas en otros servicios, apostando a la reutilización.

### Cracking offline

Atacar un hash robado en el equipo del atacante, sin tocar el objetivo.

### crunch

Herramienta que genera wordlists por patrón.

---

## F

### Fuerza bruta

Probar muchas contraseñas contra un usuario.

---

## H

### hashcat

Crackeador de hashes acelerado por GPU.

### Hash

Resultado irreversible de aplicar una función a una contraseña; se compara, no se descifra.

### hydra

Herramienta de fuerza bruta de credenciales en línea, multiprotocolo.

---

## J

### John the Ripper

Crackeador de hashes que detecta formatos automáticamente.

---

## L

### LLMNR/NBT-NS

Protocolos de resolución de nombres de Windows abusables para capturar hashes (Responder).

---

## M

### Máscara

Ataque dirigido por patrón de caracteres (?u?l?d).

### Mimikatz

Herramienta que extrae credenciales de la memoria (LSASS) de Windows.

---

## N

### NTLM

Hash de Windows sin salt, rápido de crackear y reutilizable por pass-the-hash.

---

## P

### Pass-the-hash (PtH)

Autenticarse con el hash NTLM sin conocer la contraseña.

### Password spraying

Probar una contraseña común contra muchos usuarios para evitar bloqueos.

---

## R

### Reglas

Transformaciones que mutan cada palabra de una wordlist (best64, OneRule).

### Responder

Herramienta que envenena LLMNR/NBT-NS para capturar hashes NetNTLM.

---

## S

### Salt

Valor aleatorio único por usuario que se añade antes de hashear; frustra las rainbow tables.

### secretsdump

Herramienta de Impacket que vuelca hashes de SAM, LSA y NTDS.

---

<p align="center"><em>Glosario de la semana</em></p>
