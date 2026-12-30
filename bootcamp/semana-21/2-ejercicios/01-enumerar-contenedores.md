# 🏋️ Ejercicio 01: Enumerar y entender contenedores

**Tiempo:** 55 min · **Blanco:** tu propio Docker en Kali o una sala de contenedores

> ⚖️ Solo tus contenedores o laboratorios autorizados.

---

## 🎯 Objetivo

Reconocer un contenedor y su superficie de ataque.

## Paso 1: Monta un contenedor de práctica

```bash
docker run -it --name lab alpine:3.21 sh
```

**Responde:**
- ¿Qué diferencia hay entre esta instancia y la imagen `alpine:3.21`?

## Paso 2: ¿Estoy en un contenedor?

Dentro del contenedor:

```bash
cat /proc/1/cgroup | grep -i docker
ls -la /.dockerenv
```

**Responde:**
- ¿Qué indicadores confirman que estás en un contenedor?

## Paso 3: Enumera la superficie

```bash
env          # ¿secretos en variables?
mount        # ¿montajes del host?
capsh --print 2>/dev/null || cat /proc/self/status | grep Cap
```

**Responde:**
- ¿Hay variables, montajes o capabilities que llamen la atención?

## Paso 4: Config peligrosa (concepto)

**Responde:**
- ¿Por qué montar `/var/run/docker.sock` en un contenedor es tan grave?

---

## ✅ Al terminar

- [ ] Monté un contenedor y lo distinguí de la imagen
- [ ] Confirmé que estaba dentro de un contenedor
- [ ] Enumeré su superficie

[← Teoría](../1-teoria/04-imagenes-supplychain.md) · [Siguiente: Escape →](02-escape.md)