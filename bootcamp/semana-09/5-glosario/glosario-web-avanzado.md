# 📖 Glosario - Web Hacking II

## Términos de control de acceso, configuración y SSRF

---

## B

### Broken Access Control

Fallo que permite acceder a lo que no corresponde estando autenticado; A01:2025.

---

## C

### Cabeceras de seguridad

Cabeceras HTTP (CSP, HSTS, X-Frame-Options) que mitigan ataques del lado cliente.

### CIS Benchmarks

Guías de endurecimiento (hardening) de sistemas y servicios.

### Control de acceso

Mecanismo que decide qué puede hacer un usuario autenticado (autorización).

### Credenciales por defecto

Usuario y contraseña que trae un producto de fábrica (admin/admin); fallo de configuración.

---

## D

### Diseño inseguro

Vulnerabilidad originada en el diseño, no en el código; A06:2025.

---

## E

### Escalada horizontal

Acceder a datos de otro usuario del mismo nivel.

### Escalada vertical

Ganar privilegios superiores (usuario a administrador).

---

## F

### Forced browsing

Acceder a rutas protegidas adivinando la URL, sin enlace.

### Fallo de lógica de negocio

Error en las reglas de la aplicación, no técnico; invisible a escáneres.

---

## I

### IDOR

Referencia directa insegura a un objeto: cambiar un ID da acceso a datos ajenos.

---

## L

### LFI (Local File Inclusion)

Incluir un archivo local del servidor mediante entrada no validada.

---

## M

### Metadatos de la nube

Endpoint interno (169.254.169.254) que entrega credenciales; objetivo clásico de SSRF.

---

## P

### Path traversal

Usar `../` para salir del directorio permitido y leer archivos del sistema.

---

## R

### RFI (Remote File Inclusion)

Incluir un archivo remoto del atacante; lleva a ejecución de código.

### RCE (Remote Code Execution)

Ejecución de código arbitrario en el servidor; de las vulnerabilidades más graves.

---

## S

### Security Misconfiguration

Configuración insegura del entorno; A02:2025.

### SSRF (Server-Side Request Forgery)

Forzar al servidor a hacer peticiones a destinos que el atacante elige.

---

## W

### Webshell

Archivo con código que ejecuta comandos en el servidor; da RCE.

### Webroot

Directorio raíz que el servidor web sirve; guardar subidas fuera de él mitiga webshells.

---

<p align="center"><em>Glosario de la semana</em></p>
