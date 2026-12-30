# 🛡️ Enumeración responsable y postura defensiva

<img src="../0-assets/04-defensa-ad.svg" alt="Defensa de AD" width="100%">

---

## 🎯 Objetivos de aprendizaje

- Enumerar AD de forma segura y sigilosa
- Entender qué deja en los logs
- Conocer las defensas de AD
- Preparar el informe

---

## 📚 Enumerar deja rastro

La enumeración de AD **no** es invisible. Cada consulta LDAP, cada sesión SMB, cada recolección de BloodHound genera eventos. Un defensor con buena monitorización lo ve. En un pentest, esto importa:

- **SharpHound** ruidoso puede disparar alertas.
- Las consultas masivas a LDAP son detectables.
- El password spraying genera muchos fallos de autenticación.

Enumera con criterio: lo necesario, al ritmo acordado.

---

## 📊 Qué ven los defensores

| Acción | Evento (Windows) |
| --- | --- |
| Inicio de sesión fallido | 4625 |
| TGT solicitado | 4768 |
| TGS solicitado | 4769 (clave para detectar Kerberoasting) |
| Enumeración de grupos sensibles | 4661, 4662 |

Un pico de eventos **4769** para muchos SPN en poco tiempo grita «Kerberoasting».

---

## 🛡️ Defensas de Active Directory

| Defensa | Frena |
| --- | --- |
| **Contraseñas largas en cuentas de servicio** (25+ car.) | Kerberoasting (hash incrackeable) |
| **gMSA** (cuentas gestionadas) | Contraseñas de servicio débiles |
| **Preautenticación activada** | AS-REP roasting |
| **Tier model / PAW** | Limita el movimiento lateral |
| **LAPS** (contraseñas de admin local únicas) | Reutilización de credenciales |
| **Monitorización (4769, 4625)** | Detecta Kerberoasting y spraying |
| **Rotar krbtgt** | Golden Tickets |

> 💡 La defensa más barata contra Kerberoasting: contraseñas de 25+ caracteres (o gMSA) en las cuentas de servicio. Un hash de una contraseña así no se crackea en tiempo útil.

---

## 📝 Hacia el informe

Tu enumeración alimenta el informe (semana 23). Documenta:

- La estructura del dominio y las cuentas sensibles.
- Los **caminos** a Domain Admin que encontró BloodHound.
- Las configuraciones débiles (SPN con contraseña débil, AS-REP, ACL peligrosas).
- Para cada una, la **remediación**.

---

## 🔗 Cierre

```
18 AD I: enumeración  → el mapa del dominio
19 AD II: ataques     → Kerberoasting, PtH, lateral, Golden Ticket
```

Con el mapa en la mano, la semana 19 ejecuta los ataques.

---

## ✅ Comprueba que entendiste

1. ¿Por qué la enumeración de AD no es invisible?
2. ¿Qué evento delata un Kerberoasting?
3. ¿Cuál es la defensa más barata contra Kerberoasting?

[← Kerberos](03-kerberos.md) · [Ejercicios →](../2-ejercicios/01-fundamentos-ad.md)