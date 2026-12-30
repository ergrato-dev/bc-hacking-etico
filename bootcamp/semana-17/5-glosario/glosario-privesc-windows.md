# 📖 Glosario - Escalada en Windows

## Términos de escalada de privilegios en Windows

---

## A

### accesschk

Herramienta de Sysinternals que muestra permisos de servicios y archivos.

### AlwaysInstallElevated

Configuración que instala cualquier .msi como SYSTEM si dos claves del registro están activas.

---

## D

### DLL hijacking

Cargar una DLL del atacante en lugar de la legítima para ejecutar código.

---

## J

### JuicyPotato

Ataque potato clásico para Windows antiguos.

---

## L

### LOLBAS

Catálogo de binarios legítimos de Windows abusables (Living Off the Land).

---

## P

### PowerUp

Script de PowerShell que comprueba vectores de escalada (Invoke-AllChecks).

### PrintSpoofer

Ataque potato para Windows 10/Server 2019+ con SeImpersonate.

---

## R

### Ruta sin comillas

Servicio con ruta con espacios sin comillas, explotable colocando un binario intermedio.

---

## S

### SeBackupPrivilege

Privilegio que permite leer cualquier archivo (SAM, SYSTEM).

### SeDebugPrivilege

Privilegio para depurar procesos y volcar memoria (LSASS).

### SeImpersonatePrivilege

Privilegio para suplantar tokens; habilita los ataques potato hacia SYSTEM.

### Seatbelt

Herramienta de recolección de información de seguridad en C#.

### Suplantación de token

Usar el token de acceso de otro proceso para actuar con su identidad.

### SYSTEM

Cuenta NT AUTHORITY\SYSTEM, el máximo privilegio local de Windows.

---

## T

### Token de acceso

Estructura que define la identidad y los privilegios de un proceso.

---

## U

### UAC

Control de cuentas de usuario; ejecuta procesos con privilegios reducidos hasta elevar.

### UAC bypass

Técnica para elevar de admin-limitado a admin-pleno sin el diálogo de UAC.

---

## W

### wesng

Herramienta que sugiere exploits de parches faltantes desde systeminfo.

### winPEAS

Herramienta de enumeración exhaustiva de escalada en Windows.

### whoami /priv

Comando que lista los privilegios del token actual.

---

<p align="center"><em>Glosario de la semana</em></p>
