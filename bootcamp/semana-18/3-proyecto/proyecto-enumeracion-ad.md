# 🎯 Proyecto: Enumeración de un dominio Active Directory

<!-- uso-ia:inicio -->
> [!IMPORTANT]
> **Declara el uso de IA.** Tu entrega incluye un archivo `USO-IA.md`, también si no usaste IA. Sin él
> no se evalúa. Copia la [plantilla](../../../docs/plantillas/USO-IA.md) y lee la [política de uso de IA](../../../docs/uso-de-ia.md).
<!-- uso-ia:fin -->

## 📋 Descripción

Enumerarás por completo un dominio AD de laboratorio autorizado, trazarás los **caminos a Domain Admin** con BloodHound y entregarás un **informe** de la superficie de ataque, sin ejecutar aún los ataques (eso es la semana 19).

> ⚖️ **Laboratorio AD autorizado, obligatorio.** Usa **uno**:
> - Una sala de **Active Directory** de **TryHackMe**/**HackTheBox**.
> - Un **laboratorio AD propio** (Windows Server + clientes en VMs).
> - El objetivo que te asigne el instructor.
>
> Enumerar un dominio corporativo real sin contrato es delito (Ley 1273 de 2009).

---

## 🏢 Escenario

Has comprometido una máquina y tienes credenciales de un usuario de dominio sin privilegios. El cliente quiere un mapa de su AD: qué cuentas son sensibles, qué caminos llevan a Domain Admin y qué está mal configurado.

---

## 📝 Entregables

### Incremento 1: enumeración (18 pts)

Documento `enumeracion-ad.md` con:

1. **El dominio**: nombre, DC, estructura (OU, grupos sensibles).
2. **Usuarios y grupos**: enumeración con NetExec/impacket; Domain Admins y otros grupos clave.
3. **BloodHound**: recolección y al menos **un camino** a Domain Admin descrito paso a paso.
4. **Cuentas atacables**: SPN (Kerberoastables), AS-REP roasteables, permisos peligrosos (ACL), sin explotarlos aún.

### Incremento 2: el informe (12 pts)

Documento `informe-ad.md` con:

1. **Resumen ejecutivo** (máx. 200 palabras): el riesgo del dominio.
2. **Alcance, autorización y metodología**.
3. **Superficie de ataque**: cuentas sensibles, caminos a DA, configuraciones débiles, con **CVSS v4.0** donde aplique.
4. **Recomendaciones**: contraseñas de servicio fuertes/gMSA, preautenticación, LAPS, tier model, monitorización (4769).

---

## 🎓 Criterios de evaluación

| Criterio | Puntos | Se verifica |
| --- | --- | --- |
| Enumeración completa del dominio | 6 | Usuarios, grupos, shares, estructura |
| Camino a Domain Admin con BloodHound | 6 | Descrito paso a paso |
| Cuentas atacables identificadas | 4 | SPN, AS-REP, ACL |
| Informe con recomendaciones | 6 | Ejecutivo + técnico, defensas de AD |
| Enumeración responsable | 2 | Conciencia del ruido (4769, 4625) |
| Rigor ético (laboratorio autorizado) | 2 | Objetivo válido |

> En la jornada nocturna hay un solo incremento (30 pts): enumeración + un camino de BloodHound con informe.

---

## 📌 Reglas

- **No** ejecutes los ataques todavía (Kerberoasting, PtH): solo enumera e identifica. La explotación es la semana 19.
- Documenta el ruido que generaste (eventos esperables).
- Severidad con **CVSS v4.0** donde aplique.

[← Ejercicios](../2-ejercicios/04-kerberos.md) · [Semana](../README.md)