# 🗺️ Ejercicio: Mapeo a MITRE ATT&CK

## 🎯 Objetivo

Aprender a mapear técnicas de ataque al framework MITRE ATT&CK y utilizar el ATT&CK Navigator.

---

## 📋 Instrucciones

En este ejercicio mapearás escenarios de ataque reales a las tácticas y técnicas de MITRE ATT&CK.

---

## 🏋️ Ejercicio 1: Identificar Tácticas y Técnicas

### Escenario: Ataque de Ransomware

Lee el siguiente escenario y mapea cada acción a MITRE ATT&CK:

```
Cronología del ataque:

1. El atacante envía un email con documento Word malicioso
   a empleados del departamento de RRHH.

2. Un empleado abre el documento y habilita macros.
   El macro ejecuta PowerShell en segundo plano.

3. PowerShell descarga un payload desde un servidor externo
   y lo ejecuta en memoria.

4. El malware crea una tarea programada para ejecutarse
   cada vez que el usuario inicia sesión.

5. El malware enumera la red local buscando otros equipos
   y recursos compartidos.

6. Usando credenciales extraídas de memoria con Mimikatz,
   el atacante se mueve a otros equipos.

7. El atacante localiza el servidor de archivos y
   cifra todos los documentos.

8. Se muestra un mensaje exigiendo pago en Bitcoin.
```

### Tarea: Completa la tabla

| #   | Acción                        | Táctica | Técnica | ID       |
| --- | ----------------------------- | ------- | ------- | -------- |
| 1   | Email con documento malicioso |         |         | T1\_\_\_ |
| 2   | Ejecutar macro → PowerShell   |         |         | T1\_\_\_ |
| 3   | Descargar payload             |         |         | T1\_\_\_ |
| 4   | Crear tarea programada        |         |         | T1\_\_\_ |
| 5   | Enumerar red local            |         |         | T1\_\_\_ |
| 6   | Mimikatz / Movimiento lateral |         |         | T1\_\_\_ |
| 7   | Cifrar archivos               |         |         | T1\_\_\_ |
| 8   | Mensaje de rescate            |         |         | T1\_\_\_ |

### Referencia rápida de tácticas

- Initial Access
- Execution
- Persistence
- Privilege Escalation
- Defense Evasion
- Credential Access
- Discovery
- Lateral Movement
- Collection
- Command and Control
- Exfiltration
- Impact

---

## 🏋️ Ejercicio 2: ATT&CK Navigator

### Tarea

1. Accede a ATT&CK Navigator: https://mitre-attack.github.io/attack-navigator/

2. Crea un nuevo layer (Enterprise ATT&CK)

3. Colorea las técnicas identificadas en el Ejercicio 1:

   - Rojo: Técnicas observadas
   - Amarillo: Técnicas posibles

4. Exporta el layer como imagen (PNG) o JSON

### Pasos en Navigator

```
1. Click "Create New Layer" → Enterprise ATT&CK
2. Buscar técnica (Ctrl+F)
3. Click en la técnica → Cambiar color
4. Layer Controls → Export → PNG/JSON
```

---

## 🏋️ Ejercicio 3: Mapear Pentest a ATT&CK

### Escenario

Realizaste un pentest y estas son las acciones que ejecutaste:

```bash
# Fase 1: Reconocimiento
nmap -sV -sC target.com
gobuster dir -u http://target.com -w /usr/share/wordlists/dirb/common.txt

# Fase 2: Acceso inicial
sqlmap -u "http://target.com/login?user=admin" --dbs
# Obtuviste credenciales de la base de datos

# Fase 3: Ejecución
# Subiste una webshell PHP
curl -X POST -F "file=@shell.php" http://target.com/upload

# Fase 4: Post-explotación
whoami
cat /etc/passwd
find / -perm -4000 2>/dev/null
sudo -l

# Fase 5: Escalada de privilegios
# Encontraste un binario SUID vulnerable
./vulnerable_binary

# Fase 6: Persistencia
echo "* * * * * /tmp/backdoor.sh" | crontab -
ssh-keygen -t rsa
echo "tu_llave_publica" >> /root/.ssh/authorized_keys
```

### Tarea: Mapea cada comando/acción

| Comando/Acción  | Táctica | Técnica | ID  |
| --------------- | ------- | ------- | --- |
| nmap -sV -sC    |         |         |     |
| gobuster        |         |         |     |
| sqlmap          |         |         |     |
| Upload webshell |         |         |     |
| whoami          |         |         |     |
| cat /etc/passwd |         |         |     |
| find SUID       |         |         |     |
| sudo -l         |         |         |     |
| Explotar SUID   |         |         |     |
| crontab         |         |         |     |
| SSH keys        |         |         |     |

---

## 🏋️ Ejercicio 4: Detectar con ATT&CK

### Tarea

Para cada técnica del Ejercicio 3, indica:

1. **Fuente de logs** que detectaría la actividad
2. **Indicador** específico a buscar
3. **Herramienta** de detección recomendada

### Formato

```markdown
## T1046 - Network Service Discovery (nmap)

**Fuentes de logs:**

- Firewall logs
- IDS/IPS alerts
- Network flow data

**Indicadores:**

- Múltiples conexiones a puertos diferentes desde una IP
- SYN packets sin completar handshake
- Patrones de escaneo secuencial

**Herramientas:**

- Snort/Suricata
- Zeek (Bro)
- SIEM correlation rules
```

---

## 🏋️ Ejercicio 5: Grupos APT

### Tarea

Investiga un grupo APT en MITRE ATT&CK y documenta:

**Grupos sugeridos:**

- APT29 (Cozy Bear)
- APT28 (Fancy Bear)
- Lazarus Group
- FIN7
- Wizard Spider

### Formato de investigación

```markdown
## Grupo: [Nombre]

**También conocido como:**

**País de origen (atribuido):**

**Motivación:**

**Sectores objetivo:**

**Técnicas más usadas (Top 5):**

1. T1\_\_\_ -
2. T1\_\_\_ -
3. T1\_\_\_ -
4. T1\_\_\_ -
5. T1\_\_\_ -

**Malware/Herramientas asociadas:**

**Campañas conocidas:**

**Fuente:** https://attack.mitre.org/groups/G____/
```

---

## ✅ Entregables

1. [ ] Tabla de mapeo del escenario ransomware
2. [ ] Captura del ATT&CK Navigator con layer coloreado
3. [ ] Mapeo de comandos de pentest
4. [ ] Guía de detección para 5 técnicas
5. [ ] Investigación de un grupo APT

---

## 📊 Rúbrica de Evaluación

| Criterio                  | Puntos  |
| ------------------------- | ------- |
| Mapeo ransomware correcto | 25      |
| Navigator layer exportado | 15      |
| Mapeo pentest completo    | 25      |
| Guía de detección         | 20      |
| Investigación APT         | 15      |
| **Total**                 | **100** |

---

<p align="center">
  <a href="01-identificar-vulnerabilidades.md">← Ejercicio Anterior</a> |
  <a href="03-metodologia-practica.md">Siguiente Ejercicio →</a>
</p>
