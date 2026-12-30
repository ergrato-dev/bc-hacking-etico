# 🛠️ Herramientas - Semana 03

## Herramientas de Linux para Pentesting

### 📂 Gestión de Archivos

#### tree

**Descripción:** Muestra estructura de directorios en árbol.

```bash
# Instalación
sudo apt install tree

# Uso básico
tree                    # Directorio actual
tree -L 2               # Limitar profundidad
tree -d                 # Solo directorios
tree -a                 # Incluir ocultos
tree -h                 # Mostrar tamaños
```

#### ncdu

**Descripción:** Analizador de uso de disco interactivo.

```bash
# Instalación
sudo apt install ncdu

# Uso
ncdu /                  # Analizar desde raíz
ncdu ~                  # Analizar home
```

---

### 🔍 Búsqueda y Análisis

#### ripgrep (rg)

**Descripción:** Grep ultra rápido, mejor para código.

```bash
# Instalación
sudo apt install ripgrep

# Uso
rg "password" /etc/     # Buscar en directorio
rg -i "secret"          # Ignorar mayúsculas
rg -l "password"        # Solo nombres de archivo
```

#### fd

**Descripción:** Alternativa moderna a find.

```bash
# Instalación
sudo apt install fd-find

# Uso (el comando es 'fdfind' en Debian/Ubuntu)
fdfind "*.conf"         # Buscar por patrón
fdfind -t f             # Solo archivos
fdfind -H               # Incluir ocultos
```

#### bat

**Descripción:** Cat con syntax highlighting.

```bash
# Instalación
sudo apt install bat

# Uso (el comando es 'batcat' en Debian/Ubuntu)
batcat archivo.sh       # Ver con colores
batcat -n archivo       # Con números de línea
```

---

### 💻 Terminal Mejorado

#### tmux

**Descripción:** Multiplexor de terminal - múltiples sesiones.

```bash
# Instalación
sudo apt install tmux

# Comandos básicos
tmux                    # Nueva sesión
tmux new -s nombre      # Sesión con nombre
tmux ls                 # Listar sesiones
tmux attach -t nombre   # Reconectar

# Atajos (prefijo: Ctrl+b)
# Ctrl+b c    = Nueva ventana
# Ctrl+b n    = Siguiente ventana
# Ctrl+b %    = Dividir vertical
# Ctrl+b "    = Dividir horizontal
# Ctrl+b d    = Desconectar
```

#### screen

**Descripción:** Alternativa a tmux, más simple.

```bash
# Instalación
sudo apt install screen

# Uso
screen                  # Nueva sesión
screen -S nombre        # Sesión con nombre
screen -ls              # Listar
screen -r nombre        # Reconectar

# Atajos (prefijo: Ctrl+a)
# Ctrl+a c    = Nueva ventana
# Ctrl+a d    = Desconectar
```

---

### 📝 Editores de Texto

#### vim/neovim

**Descripción:** Editor de texto potente en terminal.

```bash
# Instalación
sudo apt install vim
sudo apt install neovim

# Modos básicos
# i    = Modo inserción
# Esc  = Modo normal
# :w   = Guardar
# :q   = Salir
# :wq  = Guardar y salir
# :q!  = Salir sin guardar

# Navegación
# h,j,k,l = Izq, abajo, arriba, derecha
# gg      = Inicio del archivo
# G       = Final del archivo
# /texto  = Buscar
```

#### nano

**Descripción:** Editor simple para principiantes.

```bash
# Instalación (generalmente pre-instalado)
sudo apt install nano

# Uso
nano archivo.txt

# Atajos (^ = Ctrl)
# ^O  = Guardar
# ^X  = Salir
# ^W  = Buscar
# ^K  = Cortar línea
# ^U  = Pegar
```

---

### 🔐 Herramientas de Seguridad

#### LinPEAS

**Descripción:** Script de enumeración para escalada de privilegios.

```bash
# Descargar
wget https://github.com/carlospolop/PEASS-ng/releases/latest/download/linpeas.sh

# Ejecutar
chmod +x linpeas.sh
./linpeas.sh

# O directamente desde la web
curl -L https://github.com/carlospolop/PEASS-ng/releases/latest/download/linpeas.sh | sh
```

#### pspy

**Descripción:** Monitor de procesos sin root.

```bash
# Descargar desde GitHub releases
# https://github.com/DominicBreuker/pspy

# Ejecutar
chmod +x pspy64
./pspy64
```

#### Linux Exploit Suggester

**Descripción:** Sugiere exploits de kernel.

```bash
# Descargar
wget https://raw.githubusercontent.com/mzet-/linux-exploit-suggester/master/linux-exploit-suggester.sh

# Ejecutar
chmod +x linux-exploit-suggester.sh
./linux-exploit-suggester.sh
```

---

### 📊 Monitoreo del Sistema

#### htop

**Descripción:** Monitor de procesos interactivo.

```bash
# Instalación
sudo apt install htop

# Uso
htop

# Atajos
# F9      = Matar proceso
# F6      = Ordenar
# F5      = Vista árbol
# q       = Salir
```

#### iotop

**Descripción:** Monitor de I/O de disco.

```bash
# Instalación
sudo apt install iotop

# Uso
sudo iotop
```

#### nethogs

**Descripción:** Monitor de red por proceso.

```bash
# Instalación
sudo apt install nethogs

# Uso
sudo nethogs
sudo nethogs eth0
```

---

### 🌐 Transferencia de Archivos

#### scp

**Descripción:** Copia segura entre hosts.

```bash
# Copiar local a remoto
scp archivo.txt user@host:/ruta/destino/

# Copiar remoto a local
scp user@host:/ruta/archivo.txt ./

# Copiar directorio
scp -r directorio/ user@host:/ruta/
```

#### rsync

**Descripción:** Sincronización eficiente de archivos.

```bash
# Instalación
sudo apt install rsync

# Sincronizar local
rsync -av origen/ destino/

# Sincronizar con remoto
rsync -av directorio/ user@host:/ruta/

# Con progreso
rsync -avP origen/ destino/
```

---

## 📋 Resumen de Herramientas

| Categoría | Herramienta      | Función                         |
| --------- | ---------------- | ------------------------------- |
| Archivos  | tree, ncdu       | Visualización, análisis espacio |
| Búsqueda  | ripgrep, fd, bat | Buscar y ver archivos           |
| Terminal  | tmux, screen     | Sesiones múltiples              |
| Editores  | vim, nano        | Edición de archivos             |
| Seguridad | LinPEAS, pspy    | Enumeración, monitoreo          |
| Monitor   | htop, nethogs    | Procesos, red                   |
| Transfer  | scp, rsync       | Copiar archivos                 |

---

## 🔗 Enlaces de Descarga

| Herramienta             | Link                                                                                         |
| ----------------------- | -------------------------------------------------------------------------------------------- |
| LinPEAS                 | [github.com/carlospolop/PEASS-ng](https://github.com/carlospolop/PEASS-ng)                   |
| pspy                    | [github.com/DominicBreuker/pspy](https://github.com/DominicBreuker/pspy)                     |
| GTFOBins                | [gtfobins.github.io](https://gtfobins.github.io/)                                            |
| Linux Exploit Suggester | [github.com/mzet-/linux-exploit-suggester](https://github.com/mzet-/linux-exploit-suggester) |

---

<p align="center">
  <a href="02-videos.md">← Documentación</a> |
  <a href="../5-glosario/glosario-linux.md">Glosario →</a>
</p>
