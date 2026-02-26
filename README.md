# Glamping Booking – Backend

Holiday cabin reservation system.

## Requirements

* Java 21
* Maven 3.9+
* Docker Desktop (running)
* Windows 10/11 (PowerShell)

## Environment Variables

Copy the example file:

```powershell
copy .env.example .env
```

Update values:

```
POSTGRES_USER=change_me
POSTGRES_PASSWORD=change_me
```

The `.env` file is not committed to the repository.

## Run Database (DEV)

From the project root directory:

```powershell
docker compose up -d
```

Check if the container is running:

```powershell
docker ps
```

Database is available at:

```
localhost:5434
```

## Run Backend

### IntelliJ IDEA

* Open the `backend` module
* Go to Run → Edit Configurations…
* Select BackendApplication (or create a new Spring Boot configuration if it does not exist)
* Set active profile to: `dev`
* In the Environment variables section, add:
```
POSTGRES_USER=change_me;POSTGRES_PASSWORD=change_me
```
* Run `BackendApplication`

## Swagger (API Documentation)

After starting the application:

```
http://localhost:8080/swagger-ui.html
```

## Tests
Integration tests use Testcontainers with PostgreSQL.
Docker Desktop must be installed and running.

## Troubleshooting

### Port 5434 already in use

Change the port in `docker-compose.yml`:

```yaml
ports:
  - "5435:5432"
```

Update the port in `application-dev.yml` accordingly.

### Reset Database

```powershell
docker compose down -v
docker compose up -d
```

This removes the volume and creates a clean database instance.
