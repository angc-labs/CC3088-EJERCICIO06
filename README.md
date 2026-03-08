# Ejercicio 06 - Ejecucion en PostgreSQL

Este proyecto incluye:

- `parte1.sql`
- `parte2.sql`
- `parte3.sql`

## Requisitos

- PostgreSQL instalado
- Un usuario con permisos para crear bases de datos.

## Comandos base de `psql`

```bash
psql -U <user>
```

Listar bases de datos:

```sql
\l
```

Conectarte a una base de datos:

```sql
\c ejercicio0601
```

Listar tablas de la base actual:

```sql
\dt
```

Salir:

```sql
\q
```

## Ejecución

```bash
psql -U <user> -f setup.sql
psql -U <user> -f parte1.sql
psql -U <user> -f parte2.sql
psql -U <user> -f parte3.sql
```

----

### Parte 3: diagrama ER

<img width="4471" height="2082" alt="image" src="https://github.com/user-attachments/assets/45353134-b3f9-4834-aafe-5d77e17859d9" />

