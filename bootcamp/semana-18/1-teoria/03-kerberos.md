# 🎫 Kerberos: cómo funciona

<img src="../0-assets/03-kerberos.svg" alt="Protocolo Kerberos" width="100%">

---

## 🎯 Objetivos de aprendizaje

- Entender el flujo de autenticación de Kerberos
- Conocer TGT, TGS y el KDC
- Ver dónde están las debilidades
- Preparar los ataques de la semana 19

---

## 📚 Por qué entender Kerberos

Los ataques más potentes a AD (Kerberoasting, AS-REP roasting, Golden Ticket; semana 19) abusan de **Kerberos**. Sin entender el protocolo, son magia. Con entenderlo, son lógicos.

---

## 🧩 Las piezas

| Pieza | Qué es |
| --- | --- |
| **KDC** | Centro de distribución de claves; corre en el DC |
| **TGT** | Ticket de concesión de tickets; tu «pase» inicial |
| **TGS** | Ticket de servicio; acceso a un servicio concreto |
| **SPN** | Nombre del servicio (identifica un servicio en AD) |
| **krbtgt** | Cuenta cuya clave firma todos los TGT |

---

## 🔄 El flujo (simplificado)

```
1. AS-REQ:  usuario → KDC: "soy ana, quiero un TGT"
           (cifra una marca de tiempo con su hash)
2. AS-REP:  KDC → usuario: TGT (firmado por krbtgt)
3. TGS-REQ: usuario → KDC: "con mi TGT, dame acceso al servicio X (SPN)"
4. TGS-REP: KDC → usuario: TGS para el servicio X
5. AP-REQ:  usuario → servicio X: presenta el TGS → acceso
```

El usuario prueba su identidad **una vez** (paso 1-2) y luego pide tickets de servicio sin volver a dar la contraseña. Es cómodo y seguro... si todo está bien configurado.

---

## 💥 Dónde están las debilidades

Cada paso tiene un ataque asociado (semana 19):

| Debilidad | Ataque |
| --- | --- |
| El TGS se cifra con el hash de la **cuenta del servicio** | **Kerberoasting**: pide TGS, crackea el hash offline |
| Cuentas con **preautenticación desactivada** | **AS-REP roasting**: pide AS-REP, crackea offline |
| Quien controla **krbtgt** firma cualquier TGT | **Golden Ticket**: TGT falso, acceso total |
| Un TGS robado | **Pass-the-ticket** |

> 💡 Kerberoasting es tan efectivo porque **cualquier** usuario del dominio puede pedir el TGS de una cuenta de servicio y crackearlo **offline**, sin tocar la cuenta. Si esa cuenta tiene contraseña débil y es privilegiada, es Domain Admin.

---

## 🔐 Por qué krbtgt es sagrada

La cuenta **krbtgt** firma todos los TGT. Si un atacante obtiene su hash (comprometiendo el DC), puede fabricar un **Golden Ticket**: un TGT válido para cualquier usuario, incluido Domain Admin, que dura meses. Por eso, tras un compromiso, se rota krbtgt **dos veces**.

---

## ✅ Comprueba que entendiste

1. ¿Qué diferencia un TGT de un TGS?
2. ¿Por qué Kerberoasting no toca la cuenta atacada?
3. ¿Por qué el hash de krbtgt es tan peligroso en manos de un atacante?

[← Enumeración](02-enumeracion-ad.md) · [Siguiente: Postura defensiva →](04-postura-defensiva.md)