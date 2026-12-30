# 🛠️ Herramientas - Semana 11

## Pruebas a APIs

---

## 🔍 Descubrimiento

| Herramienta | Instalación | Uso |
| --- | --- | --- |
| **kiterunner** | descarga de GitHub | Descubrir rutas de API |
| **ffuf** | preinstalado en Kali | Fuzzing de endpoints |
| **Swagger/OpenAPI** | navegador | Leer la especificación |

## 🧰 Interacción

| Herramienta | Instalación | Uso |
| --- | --- | --- |
| **Postman** | descarga oficial | Construir y repetir peticiones |
| **Burp Suite** | preinstalado en Kali | Interceptar y manipular |
| **InQL** | BApp Store | GraphQL en Burp |
| **mitmproxy** | `apt install mitmproxy` | Interceptar apps móviles |

## 🎫 Tokens

| Herramienta | Instalación | Uso |
| --- | --- | --- |
| **JWT Editor** | BApp Store | Editar y firmar JWT |
| **jwt_tool** | `pip install jwt_tool` | Ataques a JWT |
| **hashcat** | preinstalado en Kali | Fuerza bruta del secreto HS256 (modo 16500) |

## 🎯 Blancos (locales/legales)

| Blanco | Cómo |
| --- | --- |
| **crAPI** | docker compose del repo de OWASP |
| **VAmPI** | `docker run --rm -d -p 5000:5000 erev0s/vampi` |
| **DVGA** | `docker run --rm -d -p 5013:5013 -e WEB_HOST=0.0.0.0 dolevf/dvga` |

---

<p align="center">
  <a href="02-videos.md">← Documentación</a> |
  <a href="../5-glosario/glosario-apis.md">Glosario →</a>
</p>