# 🛡️ Defensa de AD y reporte

<img src="../0-assets/04-defensa.svg" alt="Defensa de Active Directory" width="100%">

---

## 🎯 Objetivos de aprendizaje

- Conocer las defensas de AD por capas
- Entender la detección de estos ataques
- Priorizar remediaciones
- Preparar el informe de un pentest de AD

---

## 📚 Defender AD es defender capas

No hay una bala de plata: AD se defiende por **capas**, cada una cortando un tramo de la cadena de ataque.

| Capa | Defensa | Corta |
| --- | --- | --- |
| Credenciales | Contraseñas fuertes, gMSA, LAPS | Roasting, reutilización |
| Kerberos | Preautenticación, AES, rotar krbtgt | AS-REP, Golden Ticket |
| Permisos | Revisar ACL, tier model, menos Domain Admins | Caminos de BloodHound |
| Movimiento lateral | Segmentación, firewall interno, deshabilitar NTLM | PtH, pivoting |
| Detección | SIEM, eventos 4768/4769/4624, honeytokens | Todo (visibilidad) |

---

## 📊 Detección

Los ataques de AD dejan huella; con monitorización se ven:

| Ataque | Señal |
| --- | --- |
| Kerberoasting | Muchos 4769 con cifrado RC4 |
| AS-REP roasting | 4768 de cuentas sin preautenticación |
| DCSync | Replicación desde una IP que no es un DC |
| Pass-the-hash | Inicios NTLM anómalos |
| Golden Ticket | TGT con tiempos de vida anómalos |

Un **honeytoken** (una cuenta de servicio señuelo con SPN) delata a quien la Kerberoastea: nadie legítimo la usa.

---

## 🎯 Priorizar la remediación

En el informe, ordena por **impacto y esfuerzo**:

1. **Rápido y alto impacto**: activar preautenticación, subir contraseñas de servicio, reducir Domain Admins.
2. **Medio**: gMSA, LAPS, segmentación, tier model.
3. **Continuo**: monitorización, revisión de ACL, honeytokens.

---

## 📝 El informe de un pentest de AD

Reúne las semanas 18-19 (y alimenta la semana 23):

1. **Resumen ejecutivo**: ¿se comprometió el dominio? ¿cómo de fácil?
2. **La cadena**: acceso inicial → enumeración → roasting/lateral → DCSync/DA, con evidencia por paso.
3. **Hallazgos**: cada debilidad con **CVSS v4.0** y remediación.
4. **La ruta crítica**: el camino más corto a DA que BloodHound reveló y cómo cortarlo.
5. **Recomendaciones priorizadas**: la tabla de arriba.

---

## 🔗 Cierre del bloque AD

```
18 AD I: enumeración  → el mapa
19 AD II: ataques     → roasting, lateral, DCSync, Golden Ticket, defensa
20 Post-explotación   → persistencia, pivoting y exfiltración en profundidad
```

Dominar AD, con ética y con un informe que permita **arreglarlo**, es el núcleo del pentest profesional.

---

## ✅ Comprueba que entendiste

1. ¿Por qué AD se defiende por capas y no con una sola medida?
2. ¿Qué es un honeytoken y qué ataque delata?
3. ¿Cómo priorizas las remediaciones en el informe?

[← Dominar el dominio](03-dominar-dominio.md) · [Ejercicios →](../2-ejercicios/01-roasting.md)