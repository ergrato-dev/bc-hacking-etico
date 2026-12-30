# 🔗 Del acceso al impacto: la cadena

<img src="../0-assets/03-cadena.svg" alt="Cadena de ataque" width="100%">

---

## 🎯 Objetivos de aprendizaje

- Encadenar vulnerabilidades en un ataque realista
- Entender por qué el impacto surge de la cadena
- Pensar como un atacante y como un defensor
- Reconocer el punto de corte más eficaz

---

## 📚 El todo es más que las partes

Un pentest realista rara vez es **una** vulnerabilidad: es una **cadena**. Varias debilidades, cada una quizá «media», se encadenan en un compromiso «crítico». Saber **encadenar** es lo que distingue a un pentester.

---

## 🧩 Una cadena típica

```
1. OSINT → un correo de empleado (semana 05)
2. Password spraying → acceso a un portal (semana 15)
3. Portal vulnerable → RCE en un servidor web (semanas 09, 14)
4. Privesc local → root/SYSTEM (semanas 16-17)
5. Credenciales en memoria → hash de un admin (semana 15)
6. Movimiento lateral → otro servidor (semana 19)
7. Kerberoasting → cuenta de servicio privilegiada (semana 19)
8. DCSync → el dominio entero (semana 19)
```

Ninguna sola es el fin del mundo; **juntas** son el control total. El informe cuenta la **historia** de la cadena.

---

## 🎭 Pensar en dos lados

| Como atacante | Como defensor |
| --- | --- |
| ¿Qué me acerca al objetivo? | ¿Qué eslabón corto más barato? |
| ¿Qué eslabón sigue? | ¿Dónde tengo visibilidad? |
| ¿Cómo encadeno? | ¿Qué detección me falta? |

El pentester profesional piensa en **ambos**: encuentra la cadena **y** señala dónde romperla.

---

## ✂️ El punto de corte

En el informe, lo más valioso no es la lista de ocho pasos, sino señalar: **«si cortas aquí, toda la cadena cae»**. A veces un solo cambio (MFA en el portal, contraseñas de servicio fuertes) invalida medio ataque. Eso es lo que el cliente necesita oír.

> 💡 La **ruta crítica** (semana 19) es la cadena más corta al objetivo. Priorizar su corte da al cliente el mayor retorno por el menor esfuerzo.

---

## ✅ Comprueba que entendiste

1. ¿Por qué el impacto surge de la cadena y no de una sola vulnerabilidad?
2. ¿Qué significa pensar como atacante y defensor a la vez?
3. ¿Qué es el punto de corte y por qué es lo más valioso del informe?

[← Ejecución y gestión](02-ejecucion-gestion.md) · [Siguiente: Carrera y práctica continua →](04-carrera-practica.md)