# 🛠️ Herramientas - Semana 21

## Contenedores y nube

---

## 🐳 Contenedores

| Herramienta | Uso |
| --- | --- |
| **docker** | Gestionar imágenes y contenedores |
| **dive** | Explorar capas de una imagen |
| **capsh** | Ver capabilities |
| **kubectl** | Cliente de Kubernetes |

## 🔍 Escaneo de imágenes

| Herramienta | Uso |
| --- | --- |
| **Trivy** | CVE, secretos, IaC |
| **Grype** | Vulnerabilidades de imágenes |
| **Docker Scout** | Análisis de imágenes |

## ☁️ Nube

| Herramienta | Uso |
| --- | --- |
| **ScoutSuite** | Auditoría multi-nube |
| **Prowler** | Comprobaciones de AWS |
| **pacu** | Explotación de AWS |
| **cloud_enum** | Buscar recursos públicos |
| **aws-cli** | Interactuar con AWS |

## 📋 Comandos clave

| Objetivo | Comando |
| --- | --- |
| ¿En contenedor? | `cat /proc/1/cgroup \| grep docker` |
| Capabilities | `cat /proc/self/status \| grep Cap` |
| Escanear imagen | `trivy image <imagen>` |
| Identidad AWS | `aws sts get-caller-identity` |

---

<p align="center">
  <a href="02-videos.md">← Documentación</a> |
  <a href="../5-glosario/glosario-contenedores-nube.md">Glosario →</a>
</p>