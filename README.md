# ec0mmerce-haskell

A small e-commerce microservice written in Haskell. It exposes a REST API with Swagger UI and persists data in PostgreSQL using native SQL queries.

## Features
- Bounded-context structure:
  - Sales (`/sales`)
  - Customers (`/customers`)
  - Suppliers (`/suppliers`)
  - Products (`/products`)
  - Payments (`/payments`)
- Service layer with native SQL queries (`postgresql-simple`)
- Swagger UI for browser-based API exploration
- PostgreSQL via Docker Compose (with authentication and persistent volume)
- API runs on port `7878`

## Project layout
- `src/Ecommerce/Domain/` — domain models per bounded context
- `src/Ecommerce/Service/` — service layer (native SQL)
- `src/Ecommerce/API/` — Servant API types and server
- `src/Ecommerce/DB/` — DB pool/connection setup
- `db/init.sql` — database schema/bootstrap
- `docker-compose.yml` — Postgres container

## Prerequisites
- Docker + Docker Compose
- GHC/Cabal (for local run), or Docker (to run the app in a container)

## 1) Configure environment variables

Create a local `.env` file from the example (do not commit real secrets):

```bash
cp .env.example .env
```

Example `.env` values (replace with your own):

```env
POSTGRES_DB=ecommerce
POSTGRES_USER=ecommerce_app
POSTGRES_PASSWORD=change_me
DB_PORT=5555
```

The application reads these environment variables:

- `DB_HOST` (default: `127.0.0.1`)
- `DB_PORT` (default: `5555`)
- `DB_NAME` (default: `ecommerce`)
- `DB_USER` (default: `ecommerce`)
- `DB_PASSWORD` (default: `ecommerce`)

## 2) Start PostgreSQL with Docker Compose

Start the database container:

```bash
docker compose --env-file .env up -d
```

This will:
- start a Postgres 16 container
- expose it on host port `${DB_PORT}` (example: `5555`)
- create the database/user using values from `.env`
- persist data in a named Docker volume
- run `db/init.sql` on first initialization

Check status/logs:

```bash
docker compose ps
docker compose logs -f postgres
```

Stop it:

```bash
docker compose down
```

## 3) Run the application

Export the app DB connection variables in your shell (use your own values; examples below match `.env.example`):

```bash
export DB_HOST=127.0.0.1
export DB_PORT=5555
export DB_NAME=ecommerce
export DB_USER=ecommerce_app
export DB_PASSWORD=change_me
```

Run locally with Cabal:

```bash
cabal run ec0mmerce-haskell
```

The API starts on `http://localhost:7878`.

### Run with Docker (optional)

If you don't have local Haskell/PostgreSQL dev libraries installed, you can run the app in a container:

```bash
docker run --rm -it \
  -p 7878:7878 \
  -e DB_HOST=host.docker.internal \
  -e DB_PORT=5555 \
  -e DB_NAME=ecommerce \
  -e DB_USER=ecommerce_app \
  -e DB_PASSWORD=change_me \
  -v "$(pwd)":/app -w /app \
  haskell:9.10-bookworm \
  bash -lc "apt-get update && apt-get install -y libpq-dev pkg-config && cabal update && cabal run ec0mmerce-haskell"
```

Note: on Linux, you may need to replace `host.docker.internal` with your host IP or use a shared Docker network.

## 4) Open Swagger UI

- Swagger UI: `http://localhost:7878/` (also available at `/docs`)
- OpenAPI JSON: `http://localhost:7878/swagger.json`
- Health check: `http://localhost:7878/health`

## Main endpoints
- `GET/POST /customers`, `GET/PUT/DELETE /customers/{id}`
- `GET/POST /suppliers`, `GET/PUT/DELETE /suppliers/{id}`
- `GET/POST /products`, `GET/PUT/DELETE /products/{id}`
- `GET/POST /sales`, `GET/DELETE /sales/{id}`
- `GET/POST /payments`, `GET/PUT/DELETE /payments/{id}`

## Notes
- `db/init.sql` is executed only on the first Postgres volume initialization.
- Do not commit `.env` or real credentials to version control.
