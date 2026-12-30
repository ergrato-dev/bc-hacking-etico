# 🐳 Contenedores: fundamentos para el pentester

<img src="../0-assets/01-contenedores.svg" alt="Contenedores" width="100%">

---

## 🎯 Objetivos de aprendizaje

- Entender qué es un contenedor y cómo difiere de una VM
- Conocer la superficie de ataque de Docker
- Reconocer configuraciones peligrosas
- Situar los contenedores en un pentest

---

## 📚 ¿Qué es un contenedor?

Un **contenedor** empaqueta una aplicación con sus dependencias y la ejecuta **aislada**, pero compartiendo el **kernel** del host. A diferencia de una **máquina virtual** (que virtualiza hardware completo), el contenedor es más ligero y comparte más con el sistema anfitrión.

```
VM:         app → SO invitado → hipervisor → host   (aislamiento fuerte)
Contenedor: app → runtime → kernel del host          (aislamiento más fino)
```

Ese kernel compartido es la clave de seguridad: un escape de contenedor te pone en el **host**.

---

## 🧱 Docker en breve

| Concepto | Qué es |
| --- | --- |
| **Imagen** | Plantilla de solo lectura (app + dependencias) |
| **Contenedor** | Instancia en ejecución de una imagen |
| **Dockerfile** | Receta para construir una imagen |
| **Registro** | Repositorio de imágenes (Docker Hub) |
| **Docker daemon** | El servicio que gestiona todo (corre como root) |

---

## 🎯 Superficie de ataque

Para el pentester, los contenedores abren vectores nuevos:

| Vector | Riesgo |
| --- | --- |
| **Socket de Docker expuesto** | `/var/run/docker.sock` accesible = root en el host |
| **Contenedor privilegiado** | `--privileged` rompe el aislamiento |
| **Imágenes con secretos** | Credenciales incrustadas en capas |
| **Imágenes vulnerables** | CVE en la app o la base (semana 12) |
| **Montajes peligrosos** | El host montado dentro del contenedor |

---

## 💥 Config peligrosa: el ejemplo clásico

Un contenedor con el **socket de Docker montado** permite crear otro contenedor que monta todo el host:

```bash
# Dentro de un contenedor con /var/run/docker.sock
docker run -v /:/host -it alpine chroot /host sh
# ahora tienes el sistema de archivos del host
```

Es el equivalente a root en el host. Por eso exponer el socket es tan grave.

---

## 🔎 Enumerar contenedores

```bash
# ¿Estoy en un contenedor?
cat /proc/1/cgroup | grep -i docker
ls -la /.dockerenv
# ¿Qué hay accesible?
env            # secretos en variables
mount          # montajes peligrosos
```

---

## ✅ Comprueba que entendiste

1. ¿En qué se diferencia un contenedor de una VM y por qué importa para la seguridad?
2. ¿Por qué un socket de Docker expuesto equivale a root en el host?
3. ¿Cómo sabes si estás dentro de un contenedor?

[← Volver a la semana](../README.md) · [Siguiente: Escape de contenedores →](02-escape-contenedores.md)