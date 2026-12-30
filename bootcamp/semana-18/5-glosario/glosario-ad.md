# 📖 Glosario - Active Directory I

## Términos de Active Directory y Kerberos

---

## A

### Active Directory (AD)

Sistema de Microsoft para gestionar de forma centralizada usuarios, equipos y recursos de una red Windows.

### AS-REP roasting

Ataque a cuentas con preautenticación desactivada para crackear su hash offline.

---

## B

### BloodHound

Herramienta que mapea AD como un grafo y revela caminos a Domain Admin.

### Bosque

Conjunto de dominios que comparten una relación de confianza.

---

## C

### Controlador de dominio (DC)

Servidor que ejecuta AD, guarda NTDS.dit y autentica al dominio.

---

## D

### Dominio

Agrupación lógica de usuarios, equipos y recursos gestionada por AD.

### Domain Admins

Grupo que administra todo el dominio.

---

## G

### Golden Ticket

TGT falso fabricado con el hash de krbtgt; da acceso total y duradero.

### GPO

Directiva de grupo; reglas y configuración aplicadas a OU o dominio.

---

## K

### KDC

Centro de distribución de claves de Kerberos; corre en el DC.

### Kerberoasting

Pedir el TGS de una cuenta de servicio (SPN) y crackear su hash offline.

### Kerberos

Protocolo de autenticación de AD basado en tickets.

### krbtgt

Cuenta cuya clave firma todos los TGT; su hash permite Golden Tickets.

---

## N

### NTDS.dit

Base de datos del DC con todos los hashes del dominio.

### NTLM

Protocolo de autenticación antiguo basado en hashes, vulnerable a PtH y relay.

---

## O

### OU

Unidad organizativa; contenedor para organizar objetos de AD.

---

## S

### SharpHound

Recolector de datos de AD para BloodHound, desde Windows.

### SPN

Service Principal Name; identifica un servicio en AD, base del Kerberoasting.

---

## T

### TGS

Ticket de servicio; da acceso a un servicio concreto.

### TGT

Ticket de concesión de tickets; el pase inicial tras autenticarse.

---

<p align="center"><em>Glosario de la semana</em></p>
