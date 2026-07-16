# HOTEL_BI

Proyecto de inteligencia de negocios orientado a un hotel con arquitectura source -> stage -> warehouse.

## Componentes
- MySQL: base de gestión (`hotel_gestion`) en el puerto 3309.
- PostgreSQL: base operativa (`hotel_operaciones`) en el puerto 5434.
- PostgreSQL stage: base de staging (`datawarehouse`) en el puerto 5452.
- Adminer: accesos web en `http://localhost:8092` y `http://localhost:8093`.

## Estructura
- `mysql-init/`: scripts de creación y carga de MySQL.
- `postgres-init/`: scripts de creación y carga de PostgreSQL.
- `stage-init/`: scripts de creación del esquema `stg`.
- `scripts/generar_datos.py`: genera y carga un volumen mayor de datos de negocio en MySQL y PostgreSQL.
- `scripts/exportar_excel.py`: genera `Gestion.xlsx` y `Operaciones.xlsx` en `datos_excel/`.
- `pentaho/`: plantillas base para jobs y transforms de Pentaho.

## Uso rápido
1. `docker compose up -d`
2. `python scripts/generar_datos.py`
3. `python scripts/transformar_stage.py`
4. `python scripts/exportar_excel.py`

## Transformación ETL
- `scripts/transformar_stage.py`: realiza la carga desde MySQL/PostgreSQL hacia las tablas del schema `stg` y los modelos base de warehouse.
- El flujo queda preparado para ser adaptado a Pentaho Spoon como un job/transform adicional sobre el mismo origen de datos.

## Archivos generados
- `datos_excel/Gestion.xlsx`
- `datos_excel/Operaciones.xlsx`
