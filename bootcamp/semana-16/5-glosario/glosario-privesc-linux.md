# 📖 Glosario - Escalada en Linux

## Términos de escalada de privilegios en Linux

---

## /

### /etc/passwd

Archivo de usuarios; si es escribible, permite crear un usuario root.

### /etc/shadow

Archivo con los hashes; si es legible, se crackean (semana 15).

---

## C

### Capabilities

Permisos concretos del kernel (cap_setuid, etc.) que pueden dar escalada sin SUID completo.

### Cron job

Tarea programada; si corre como root y su script es escribible, permite escalar.

---

## D

### DirtyCow / DirtyPipe

Exploits de kernel históricos (CVE-2016-5195, CVE-2022-0847) de escritura y escalada.

---

## E

### Escalada horizontal

Pasar a otro usuario del mismo nivel de privilegio.

### Escalada vertical

Pasar de usuario normal a root.

---

## G

### getcap

Comando que lista los binarios con capabilities.

### GTFOBins

Catálogo de binarios Unix y cómo abusarlos para shells o escalada.

---

## K

### Kernel exploit

Exploit que abusa de una vulnerabilidad del núcleo para obtener root; último recurso.

---

## L

### linpeas

Herramienta de enumeración exhaustiva que resalta vectores de escalada.

---

## P

### PATH hijacking

Manipular la variable PATH para que un programa ejecute un binario del atacante.

### Privilege escalation

Pasar de un acceso limitado a uno de mayor privilegio.

### pspy

Herramienta que monitoriza procesos y cron sin necesidad de privilegios.

---

## R

### root

Cuenta de Linux con UID 0 y control total.

---

## S

### SGID

Bit que ejecuta un binario con el grupo de su dueño.

### SUID

Bit que ejecuta un binario con los privilegios de su dueño (root = peligroso).

### sudo

Mecanismo para ejecutar comandos como otro usuario; mal configurado, da root.

### sudo -l

Comando que lista qué puede ejecutar el usuario vía sudo.

---

<p align="center"><em>Glosario de la semana</em></p>
