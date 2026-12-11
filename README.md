# Base de datos del catálogo

Backup de PostgreSQL en `initdb/zz_backup_20261204_204048.sql`.

## Arrancar

Con Docker en ejecución, desde la raíz del repositorio:

```bash
docker compose up -d
```

PostgreSQL 19 crea la base de datos `catalogo` e importa los archivos SQL
de `initdb/` automáticamente al inicializar un volumen vacío.
Los siguientes arranques conservan los datos del volumen.

Conexión local: `localhost:5432`, usuario `postgres`, contraseña `postgres`.
Son credenciales de ejemplo para esta práctica local.

Para detener los contenedores conservando los datos:

```bash
docker compose down
```
