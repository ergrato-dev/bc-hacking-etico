# 🗂️ Ejecución y gestión del pentest

<img src="../0-assets/02-ejecucion.svg" alt="Ejecución del pentest" width="100%">

---

## 🎯 Objetivos de aprendizaje

- Organizar el tiempo y las notas de un pentest
- Gestionar los hallazgos a medida que aparecen
- Mantener la trazabilidad y la evidencia
- Trabajar con seguridad y reversibilidad

---

## 📚 Un pentest es un proyecto

Más allá de la técnica, un pentest se **gestiona**: tiempo limitado, alcance definido, evidencia que recoger. La diferencia entre un buen y un mal pentest suele estar en la **organización**, no solo en el skill.

---

## ⏱️ Gestión del tiempo

El tiempo es finito (la ventana del contrato). Distribúyelo:

```
Reconocimiento + enumeración   ~30%  (la base de todo)
Explotación + escalada          ~40%  (el núcleo)
Post-explotación + verificación ~15%
Documentación continua          ~15%
```

No dejes el informe para el final: **documenta mientras** trabajas.

---

## 📝 Notas y trazabilidad

Toma notas **estructuradas** desde el minuto uno:

| Qué anotar | Por qué |
| --- | --- |
| Cada comando y su resultado | Reproducibilidad, evidencia |
| Cada hallazgo (aunque sea menor) | No perder nada |
| Cada credencial obtenida | Movimiento lateral, limpieza |
| Capturas con marca de tiempo | Evidencia del informe |
| Cada cambio que haces | Para revertirlo |

Herramientas: un cuaderno estructurado (CherryTree, Obsidian), o plataformas de pentest (semana 23). La regla: **si no está anotado, no pasó**.

---

## 🔍 Gestión de hallazgos

Registra cada hallazgo en cuanto aparece, con su severidad provisional. Al final, los **consolidas**, deduplicas y priorizas (semana 23). Un hallazgo sin evidencia recogida en el momento es un hallazgo que quizá no puedas demostrar.

---

## 🛟 Seguridad y reversibilidad

Operar con cuidado protege al cliente **y** a ti:

- **Reversibilidad**: anota cada cambio para deshacerlo (semana 20).
- **No romper producción**: cuidado con exploits de kernel, DoS, fuerza bruta agresiva.
- **Avisar incidentes**: si algo se cae o encuentras una brecha activa (otro atacante), informa de inmediato.
- **Respetar el alcance**: ante la duda, no lo hagas; pregunta.

---

## ✅ Comprueba que entendiste

1. ¿Por qué se documenta durante el pentest y no al final?
2. ¿Qué significa «si no está anotado, no pasó»?
3. ¿Por qué anotar cada cambio que haces?

[← Metodología integrada](01-metodologia-integrada.md) · [Siguiente: Del acceso al impacto →](03-acceso-a-impacto.md)