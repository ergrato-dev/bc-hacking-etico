# 🏃 Escape de contenedores

<img src="../0-assets/02-escape.svg" alt="Escape de contenedor" width="100%">

---

## 🎯 Objetivos de aprendizaje

- Entender qué es un escape de contenedor
- Conocer los vectores de escape comunes
- Reconocer capabilities y montajes peligrosos
- Enumerar Kubernetes a alto nivel

---

## 📚 Escapar al host

Un **escape de contenedor** es romper el aislamiento y llegar al **host** (o a otros contenedores). Como el kernel es compartido, una mala configuración o un fallo del runtime lo permiten.

---

## 🔓 Vectores de escape

| Vector | Cómo |
| --- | --- |
| **Socket de Docker** | Montado dentro → crear contenedor que monta el host (teoría 01) |
| **`--privileged`** | Acceso a los dispositivos del host; montar discos |
| **Capabilities peligrosas** | `CAP_SYS_ADMIN`, `CAP_SYS_PTRACE` |
| **Montajes del host** | `/`, `/etc` o `/root` montados dentro |
| **Fallo del runtime** | CVE en runc/containerd (parchear) |

```bash
# Contenedor privilegiado: montar el disco del host
fdisk -l
mount /dev/sda1 /mnt
chroot /mnt sh
```

---

## 🎖️ Capabilities en contenedores

Un contenedor con `CAP_SYS_ADMIN` puede hacer casi de todo. Revisa las capabilities:

```bash
capsh --print
# o
cat /proc/self/status | grep Cap
```

`CAP_SYS_ADMIN`, `CAP_SYS_PTRACE` y `CAP_SYS_MODULE` son caminos conocidos de escape.

---

## ☸️ Kubernetes: la orquestación

**Kubernetes (k8s)** orquesta muchos contenedores. Su superficie de ataque es amplia:

| Elemento | Riesgo |
| --- | --- |
| **API server** | El cerebro; si es accesible, control del clúster |
| **kubelet** | Agente en cada nodo; a veces sin autenticar |
| **Tokens de ServiceAccount** | Montados en los pods; dan acceso a la API |
| **RBAC mal configurado** | Permisos excesivos entre pods |
| **etcd** | Base de datos del clúster (secretos) |

```bash
# Dentro de un pod: el token de ServiceAccount
cat /var/run/secrets/kubernetes.io/serviceaccount/token
# Probar la API
kubectl --token=$TOKEN get pods
```

---

## 🛡️ Defensas

- **No** montar el socket de Docker en contenedores.
- **No** usar `--privileged` salvo necesidad extrema.
- Contenedores **sin root** (usuario no privilegiado).
- Imágenes mínimas y **escaneadas** (teoría 03).
- RBAC estricto y tokens limitados en k8s.

---

## ✅ Comprueba que entendiste

1. ¿Qué es un escape de contenedor y por qué el kernel compartido lo facilita?
2. ¿Por qué `--privileged` es tan peligroso?
3. ¿Qué da el token de ServiceAccount en Kubernetes?

[← Fundamentos](01-fundamentos-contenedores.md) · [Siguiente: Seguridad en la nube →](03-seguridad-nube.md)