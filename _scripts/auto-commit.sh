#!/bin/bash
#====================================
# Bootcamp Hacking Ético - Auto-commit Script
# Ejercicio: Automatización de commits
# Descripción: Script para auto-commit cada 5 minutos via cron
#
# WHY: Evitar pérdida de progreso durante el desarrollo
# WHAT FOR: Guardar snapshots automáticos del trabajo
# IMPACT: Garantiza que nunca se pierda más de 5 min de trabajo
#
# ⚠️ ADVERTENCIA: Solo para uso en desarrollo local.
# No usar en producción o repositorios compartidos sin consenso.
#====================================

# WHY: Definimos la ruta del proyecto como variable
# WHAT FOR: Facilitar la reutilización y modificación del script
# IMPACT: Un solo lugar para cambiar la ruta si es necesario
PROJECT_DIR="/home/epti/Documents/epti-dev/bc-channel/bc-hacking-etico"

# WHY: Cambiamos al directorio del proyecto
# WHAT FOR: Asegurar que git opere en el repositorio correcto
# IMPACT: Evita commits accidentales en otros repositorios
cd "$PROJECT_DIR" || exit 1

# WHY: Verificamos si hay cambios pendientes
# WHAT FOR: Evitar commits vacíos innecesarios
# IMPACT: Mantiene el historial de git limpio y significativo
if [[ -n $(git status --porcelain) ]]; then
    # WHY: Agregamos todos los cambios al staging
    # WHAT FOR: Incluir archivos nuevos, modificados y eliminados
    # IMPACT: Captura completa del estado actual del proyecto
    git add -A
    
    # WHY: Creamos el commit con timestamp
    # WHAT FOR: Identificar cuándo se hizo cada snapshot
    # IMPACT: Facilita la navegación temporal en el historial
    TIMESTAMP=$(date +"%Y-%m-%d %H:%M:%S")
    git commit -m "chore(auto): work in progress snapshot

[WHAT] Auto-commit del progreso actual
[FOR] Respaldo automático cada 5 minutos
[IMPACT] Snapshot guardado: $TIMESTAMP"
    
    echo "✅ Auto-commit realizado: $TIMESTAMP"
else
    echo "ℹ️  Sin cambios pendientes: $(date +"%H:%M:%S")"
fi
