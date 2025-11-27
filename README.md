# Proyecto de Modelado y Análisis de Datos para E-commerce

## Propósito del Proyecto

Como ingeniero de datos en una pequeña empresa de comercio electrónico en crecimiento, tu objetivo es centralizar y estructurar los datos del negocio. Esto permitirá que los ejecutivos tomen decisiones informadas basadas en análisis claros y confiables.

Actualmente, los datos se encuentran dispersos en archivos CSV. La meta es construir un **modelo de datos integrado y dimensional** que:

- Combine las fuentes de información necesarias.
- Permita responder preguntas del negocio mediante consultas SQL.
- Facilite la generación de reportes y análisis por parte de los analistas de negocio.
- Siga la metodología de **modelado conceptual, lógico y físico**, plasmando claramente las relaciones entre las entidades.
- Sirva como base para un **modelo analítico (dimensional)** que soporte decisiones estratégicas del negocio.

---

## Requisitos Previos

Antes de comenzar, asegúrate de tener instaladas las siguientes herramientas:

- Docker
- Docker Compose
- Python 3.8 o superior

---

## Instalación y Configuración

Se recomienda crear un **entorno virtual** para aislar las dependencias del proyecto.

### En Windows

### 1. Crear el entorno virtual

```bash
python -m venv venv
```

### 2. Activar el entorno virtual

```bash
venv\Scripts\activate
```

Al activar el entorno, notarás que el prompt de la terminal cambia para mostrar (venv), indicando que estás trabajando dentro del entorno virtual.

### 3. Instalar las dependencias de Python

    pip install --upgrade pip
    pip install -r requirements.txt

Esto instalará las siguientes librerías:

- pandas
- matplotlib
- sqlalchemy
- psycopg2-binary
- python-dotenv
- jupyter
- ipykernel
- pprint
- seaborn

### 3.1 Configurar Jupyter para usar el entorno virtual

Después de instalar las dependencias, configurar Jupyter para que reconozca el entorno virtual:pandas

    python -m ipykernel install --user --name=venv --display-name "Python (ProyectoIntegradorM2)"

### 3.2. Desactivar el entorno virtual

    deactivate

### 4. Iniciar PostgreSQL con Docker

Para levantar la base de datos PostgreSQL, se utiliza Docker. Ejecutar:

    docker-compose up

Esto creará un contenedor con:

- Base de datos: ecommerce
- Usuario: martin
- Contraseña: martin
- Puerto: 5433

### Estructura del Proyecto

Proyecto/
├── 1. Exploracion y Limpieza de Datos/
│ ├── eda_ORM.py
│ ├── sql/
│ │ ├── integridad_negocio_ecommerce.sql
│ │ ├── integridad_referencial.sql
│ │ ├── integridad_semantica.sql
│ │ └── validacion_datos.sql
│ ├── dataset/
│ │ └── csv/
│ │ └── [archivos.csv]
│ ├── utils/
│ │ └── functions.py
│ └── models/
│ ├── DataBaseConnection.py
│ └── Table.py
│
├── 2. Modelado Dimensional/
│ ├── modelo_conceptual.png
│ ├── modelo_logico.png
│ ├── modelo.sql
│ ├── preguntas_negocio.sql
│ ├── preguntas_negocio.txt
│ ├── documentacion_de_modelado.ipynb
│ └── DER.png
│
├── venv/
├── docker-compose.yml
├── README.md
└── requirements.txt
