#!/bin/bash
#====================================
# Bootcamp Hacking Ético - Setup Cron
# Ejercicio: Configuración de auto-commit
# Descripción: Instala/desinstala el cron job de auto-commit
#
# WHY: Automatizar la instalación del cron de auto-commit
# WHAT FOR: Facilitar la configuración inicial del entorno
# IMPACT: Setup de un comando vs configuración manual
#
# Uso:
#   ./setup-cron.sh install   # Instalar cron job
#   ./setup-cron.sh uninstall # Desinstalar cron job
#   ./setup-cron.sh status    # Ver estado actual
#
# ⚠️ ADVERTENCIA: Solo para uso en desarrollo local.
#====================================

# WHY: Definimos las rutas como variables
# WHAT FOR: Centralizar configuración y evitar errores de typo
# IMPACT: Mantenimiento más sencillo del script
SCRIPT_DIR="/home/epti/Documents/epti-dev/bc-channel/bc-hacking-etico/_scripts"
SCRIPT_PATH="$SCRIPT_DIR/auto-commit.sh"
CRON_JOB="*/5 * * * * $SCRIPT_PATH >> $SCRIPT_DIR/auto-commit.log 2>&1"
CRON_MARKER="bc-hacking-etico-autocommit"

# WHY: Función para instalar el cron job
# WHAT FOR: Agregar la tarea programada al crontab del usuario
# IMPACT: Activa el auto-commit cada 5 minutos
install_cron() {
    # Verificar si ya existe
    if crontab -l 2>/dev/null | grep -q "$CRON_MARKER"; then
        echo "⚠️  El cron job ya está instalado"
        return 1
    fi
    
    # Agregar el cron job con marcador para identificarlo
    (crontab -l 2>/dev/null; echo "$CRON_JOB # $CRON_MARKER") | crontab -
    echo "✅ Cron job instalado correctamente"
    echo "   Auto-commit cada 5 minutos activado"
    echo "   Log: $SCRIPT_DIR/auto-commit.log"
}

# WHY: Función para desinstalar el cron job
# WHAT FOR: Remover la tarea programada cuando no se necesite
# IMPACT: Detiene el auto-commit automático
uninstall_cron() {
    if ! crontab -l 2>/dev/null | grep -q "$CRON_MARKER"; then
        echo "⚠️  El cron job no está instalado"
        return 1
    fi
    
    crontab -l 2>/dev/null | grep -v "$CRON_MARKER" | crontab -
    echo "✅ Cron job desinstalado correctamente"
    echo "   Auto-commit desactivado"
}

# WHY: Función para verificar el estado
# WHAT FOR: Saber si el auto-commit está activo o no
# IMPACT: Transparencia sobre el estado del sistema
status_cron() {
    echo "📋 Estado del auto-commit:"
    echo ""
    if crontab -l 2>/dev/null | grep -q "$CRON_MARKER"; then
        echo "   ✅ ACTIVO - Auto-commit cada 5 minutos"
        echo ""
        echo "   Cron job actual:"
        crontab -l 2>/dev/null | grep "$CRON_MARKER"
    else
        echo "   ❌ INACTIVO - No hay auto-commit configurado"
    fi
}

# WHY: Procesamos el argumento del usuario
# WHAT FOR: Permitir diferentes acciones desde la línea de comandos
# IMPACT: Script versátil con múltiples funcionalidades
case "$1" in
    install)
        install_cron
        ;;
    uninstall)
        uninstall_cron
        ;;
    status)
        status_cron
        ;;
    *)
        echo "Uso: $0 {install|uninstall|status}"
        echo ""
        echo "  install   - Instala el cron job de auto-commit (cada 5 min)"
        echo "  uninstall - Desinstala el cron job"
        echo "  status    - Muestra el estado actual"
        exit 1
        ;;
esac
