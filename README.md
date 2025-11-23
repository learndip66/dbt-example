# dbt-example

## Configuración del Entorno

### Instalación y Configuración

```bash
# Crear entorno virtual
python3 -m venv .venv

# Activar entorno virtual
source .venv/bin/activate

# Instalar dependencias
pip install -r requirements.txt
```

### Verificación de Instalación

```bash
# Verificar que dbt está instalado correctamente
dbt --help
```

## Comandos dbt Disponibles

### Comandos de Gestión del Proyecto

#### `dbt init`
Inicializa un nuevo proyecto dbt.

```bash
dbt init project_name
```

#### `dbt deps`
Instala paquetes dbt especificados.

```bash
dbt deps
```

#### `dbt clean`
Elimina todas las carpetas en la lista clean-targets.

```bash
dbt clean
```

### Comandos Principales

#### `dbt build`
Ejecuta todos los seeds, modelos, snapshots y tests en orden DAG.

```bash
dbt build
```

#### `dbt run`
Compila SQL y ejecuta contra el target actual.

```bash
dbt run
```

#### `dbt test`
Ejecuta tests sobre los datos en modelos desplegados.

```bash
dbt test
```

### Comandos de Gestión de Datos

#### `dbt seed`
Carga datos desde archivos CSV hacia tu data warehouse.

```bash
dbt seed
```

#### `dbt snapshot`
Ejecuta snapshots definidos en tu proyecto.

```bash
dbt snapshot
```

### Comandos de Desarrollo

#### `dbt compile`
Genera SQL ejecutable desde source, model, test y archivos de análisis.

```bash
dbt compile
```

#### `dbt show`
Genera SQL ejecutable para un recurso nombrado o consulta inline.

```bash
dbt show --select model_name
```

#### `dbt parse`
Parsea el proyecto y proporciona información sobre rendimiento.

```bash
dbt parse
```

### Comandos de Documentación y Análisis

#### `dbt docs`
Genera o sirve el sitio web de documentación para tu proyecto.

```bash
# Generar documentación
dbt docs generate

# Servir documentación
dbt docs serve
```

#### `dbt list`
Lista los recursos en tu proyecto.

```bash
dbt list
```

#### `dbt source`
Gestiona las fuentes de tu proyecto.

```bash
dbt source freshness
```

### Comandos Avanzados

#### `dbt debug`
Muestra información sobre el entorno dbt actual y configuración.

```bash
dbt debug
```

#### `dbt retry`
Reintenta los nodos que fallaron en la ejecución anterior.

```bash
dbt retry
```

#### `dbt run-operation`
Ejecuta la macro nombrada con argumentos proporcionados.

```bash
dbt run-operation macro_name
```

#### `dbt clone`
Crea clones de nodos seleccionados basados en su ubicación.

```bash
dbt clone
```

## Flujo de Trabajo Típico

```bash
# 1. Activar entorno virtual
source .venv/bin/activate

# 2. Instalar/actualizar dependencias
dbt deps

# 3. Verificar configuración
dbt debug

# 4. Ejecutar seeds (cargar datos CSV)
dbt seed

# 5. Ejecutar modelos
dbt run

# 6. Ejecutar tests
dbt test

# 7. Generar documentación
dbt docs generate
dbt docs serve
```

## Notas Adicionales

- Asegúrate de tener configurado correctamente tu `profiles.yml`
- Utiliza `dbt build` para ejecutar todo el pipeline en el orden correcto
- Los comandos pueden ser combinados con selectores (`--select`, `--exclude`)
- Consulta `dbt --help` o `dbt [command] --help` para más opciones específicas