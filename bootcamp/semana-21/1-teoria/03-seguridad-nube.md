# ☁️ Seguridad en la nube

<img src="../0-assets/03-nube.svg" alt="Seguridad en la nube" width="100%">

---

## 🎯 Objetivos de aprendizaje

- Entender el modelo de responsabilidad compartida
- Reconocer los errores de configuración más comunes
- Conocer los ataques a identidades y metadatos
- Enumerar recursos en la nube

---

## 📚 La nube cambia el modelo

En la nube (AWS, Azure, GCP) la seguridad es de **responsabilidad compartida**: el proveedor asegura la infraestructura, pero **tú** aseguras tu configuración, tus identidades y tus datos. La mayoría de las brechas en la nube son **errores de configuración del cliente**, no fallos del proveedor.

---

## 🪣 Los errores clásicos

| Error | Riesgo |
| --- | --- |
| **Buckets públicos** (S3, Blob) | Datos expuestos a internet |
| **Claves de API filtradas** | En código, repos, variables (semana 05) |
| **Permisos IAM excesivos** | Una identidad hace más de lo que debe |
| **Grupos de seguridad abiertos** | Puertos accesibles desde cualquier IP |
| **Secretos en texto** | En configuraciones, imágenes, logs |

Un **bucket público** con datos sensibles es la brecha de nube más común y más fácil de evitar.

---

## 🆔 Ataques a identidades (IAM)

La identidad es el nuevo perímetro. Los ataques apuntan a **IAM**:

- **Claves filtradas** → acceso directo con los permisos de esa identidad.
- **Escalada de privilegios IAM**: una política mal hecha deja a una identidad **ampliar** sus propios permisos.
- **Roles asumibles**: saltar de una identidad a otra con más poder.

```bash
# Con unas claves de AWS: ¿quién soy y qué puedo?
aws sts get-caller-identity
aws iam get-account-authorization-details   # si hay permisos
```

---

## 🛰️ El servicio de metadatos

Las instancias en la nube tienen un **servicio de metadatos** interno (`169.254.169.254`) con credenciales temporales. Si una app es vulnerable a **SSRF** (semana 09), un atacante lo consulta y **roba** las credenciales de la instancia:

```bash
# Vía SSRF, la app pide:
http://169.254.169.254/latest/meta-data/iam/security-credentials/
```

Por eso SSRF es tan grave en la nube. IMDSv2 (con token) lo mitiga.

---

## 🔎 Enumerar la nube

| Herramienta | Uso |
| --- | --- |
| **ScoutSuite** | Auditoría multi-nube de configuración |
| **Prowler** | Comprobaciones de seguridad en AWS |
| **pacu** | Framework de explotación de AWS |
| **cloud_enum** | Buscar buckets/recursos públicos |

---

## ✅ Comprueba que entendiste

1. ¿Qué significa «responsabilidad compartida»?
2. ¿Por qué un bucket público es la brecha de nube más común?
3. ¿Cómo convierte un SSRF en robo de credenciales en la nube?

[← Escape de contenedores](02-escape-contenedores.md) · [Siguiente: Imágenes y supply chain →](04-imagenes-supplychain.md)