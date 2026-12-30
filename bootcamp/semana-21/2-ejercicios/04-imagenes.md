# 🏋️ Ejercicio 04: Escanear imágenes

**Tiempo:** 50 min · **Blanco:** imágenes de Docker en tu Kali

---

## 🎯 Objetivo

Encontrar vulnerabilidades y secretos en imágenes de contenedor.

## Paso 1: Instala Trivy

```bash
# según la doc oficial de Trivy, versión fijada
trivy --version
```

**Responde:**
- ¿Qué versión usas? (Fijada, nunca `latest`, con 7+ días.)

## Paso 2: Escanea una imagen

```bash
trivy image nginx:1.27.3
trivy image --severity CRITICAL,HIGH nginx:1.27.3
```

**Responde:**
- ¿Cuántas vulnerabilidades críticas/altas tiene? ¿De la base o de la app?

## Paso 3: Compara con una base mínima

```bash
trivy image alpine:3.21
```

**Responde:**
- ¿Por qué una base mínima tiene menos superficie?

## Paso 4: Busca secretos

```bash
# Construye una imagen con un "secreto" de prueba y escanéala
trivy image --scanners secret <tu_imagen>
docker history <tu_imagen>
```

**Responde:**
- ¿Encontró el secreto? ¿Por qué un secreto «borrado» en una capa posterior sigue ahí?

## Paso 5: Imagen segura

**Responde:**
- Lista cinco prácticas para una imagen segura (base, versión, usuario, secretos, escaneo).

---

## ✅ Al terminar

- [ ] Escaneé imágenes con Trivy
- [ ] Comparé superficie entre bases
- [ ] Busqué secretos en capas

[← Nube](03-nube.md) · [Proyecto →](../3-proyecto/proyecto-contenedores-nube.md)