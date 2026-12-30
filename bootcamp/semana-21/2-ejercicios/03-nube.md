# 🏋️ Ejercicio 03: Configuración de nube

**Tiempo:** 55 min · **Blanco:** una cuenta de laboratorio (nivel gratuito) o un simulador autorizado

> ⚖️ Solo tu propia cuenta de nube o un laboratorio autorizado (p. ej. salas cloud de TryHackMe/HackTheBox).

---

## 🎯 Objetivo

Reconocer y auditar errores de configuración en la nube.

## Paso 1: Responsabilidad compartida

**Responde:**
- En la nube, ¿qué asegura el proveedor y qué aseguras tú? Da un ejemplo de cada uno.

## Paso 2: Bucket público (concepto/laboratorio)

En un laboratorio o tu cuenta:

```bash
# Buscar recursos públicos
# (cloud_enum o la consola del proveedor)
```

**Responde:**
- ¿Por qué un bucket público con datos sensibles es tan común y tan grave?

## Paso 3: Identidad y permisos

Con unas credenciales de laboratorio:

```bash
aws sts get-caller-identity
aws iam list-attached-user-policies --user-name <usuario>
```

**Responde:**
- ¿Quién eres y qué permisos tienes? ¿Son más de los necesarios?

## Paso 4: Metadatos y SSRF

**Responde:**
- ¿Cómo convierte un SSRF (semana 09) en robo de credenciales de la instancia? ¿Qué es `169.254.169.254`?

## Paso 5: Auditoría

Si tienes acceso, corre una auditoría:

```bash
# ScoutSuite o Prowler contra tu cuenta de laboratorio
```

**Responde:**
- ¿Qué hallazgos de configuración reportó?

---

## ✅ Al terminar

- [ ] Entiendo la responsabilidad compartida
- [ ] Reconozco buckets públicos e IAM excesivo
- [ ] Conecto SSRF con el robo de credenciales de metadatos

[← Escape](02-escape.md) · [Siguiente: Imágenes →](04-imagenes.md)