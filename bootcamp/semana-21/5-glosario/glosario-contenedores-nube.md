# 📖 Glosario - Contenedores y nube

## Términos de seguridad de contenedores y nube

---

## B

### Bucket público

Almacenamiento en la nube (S3, Blob) accesible desde internet; brecha de nube común.

---

## C

### Capability

Permiso concreto del kernel; algunas (CAP_SYS_ADMIN) facilitan el escape de un contenedor.

### Contenedor

Empaquetado de una app aislada que comparte el kernel del host.

### Contenedor privilegiado

Contenedor con --privileged; acceso a los dispositivos del host, facilita el escape.

### Cadena de suministro

Riesgos de imágenes base, dependencias y registros no confiables.

---

## D

### Docker socket

/var/run/docker.sock; montado dentro de un contenedor equivale a root en el host.

---

## E

### Escape de contenedor

Romper el aislamiento y llegar al host o a otros contenedores.

### etcd

Base de datos de Kubernetes que guarda el estado y los secretos del clúster.

---

## G

### Grype

Escáner de vulnerabilidades de imágenes de contenedor.

---

## I

### IAM

Gestión de identidades y accesos en la nube; nuevo perímetro de seguridad.

### IMDSv2

Versión del servicio de metadatos que exige token; mitiga el robo por SSRF.

### Imagen

Plantilla de solo lectura (app + dependencias) de la que se instancian contenedores.

---

## K

### Kubelet

Agente de Kubernetes en cada nodo; a veces accesible sin autenticar.

### Kubernetes

Orquestador de contenedores con amplia superficie de ataque.

---

## M

### Metadatos (169.254.169.254)

Servicio interno con credenciales temporales de la instancia; objetivo de SSRF.

---

## R

### RBAC

Control de acceso basado en roles; mal configurado da permisos excesivos.

### Responsabilidad compartida

Modelo de nube: el proveedor asegura la infraestructura; el cliente, su configuración.

---

## S

### ScoutSuite

Herramienta de auditoría de configuración multi-nube.

### ServiceAccount

Identidad de un pod en Kubernetes; su token da acceso a la API.

---

## T

### Trivy

Escáner de CVE, secretos e IaC para imágenes y repos.

---

<p align="center"><em>Glosario de la semana</em></p>
