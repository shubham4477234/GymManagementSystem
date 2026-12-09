# Docker Documentation -- Gym Management System

## 1. Requirements

- Docker Desktop installed and running.
- Docker Compose (included with current Docker Desktop).
- Project folder: `D:\GymManagementSystem`

## 2. Project Docker Setup

The application runs using two Docker services:

Service Purpose Container

---

`app` Flask web application `gym-app`
`db` MySQL database `gym-db`

The application connects to MySQL using the Compose service name `db` on
the internal port `3306`.

The database is also exposed on the host at port `3308`.

## 3. Docker Images and Dependencies

### Application image

- Base image: `python:3.11-slim-bookworm`
- Uses a two-stage Docker build:
  1.  **Builder stage:** installs compilation tools and MySQL
      development dependencies, then installs Python packages.
  2.  **Runtime stage:** installs the MariaDB client runtime library
      and copies the installed Python packages from the builder stage.
- Python dependencies are installed from `requirements.txt`.
- Gunicorn is used to run the Flask application.

### Database image

- Base image: `mysql:8.0`
- The `gym.sql` file is copied into `/docker-entrypoint-initdb.d/`.
- MySQL executes this SQL file automatically when it initializes a
  new, empty database volume.

## 4. Docker Compose

The `docker-compose.yml` file defines the Flask application and MySQL
database services.

Important configuration:

- App port: `5000:5000`
- Database port: `3308:3306`
- Database service name: `db`
- Persistent database volume: `gym-mysql-data`
- Both services use the `gym-network` network.
- The app waits for the database health check before starting.

## 5. Commands to Run the Project

Run these commands in PowerShell from the project directory:

```powershell
cd D:\GymManagementSystem
```

Build the images:

```powershell
docker compose build
```

Start the containers:

```powershell
docker compose up -d
```

Check container status:

```powershell
docker compose ps
```

View application logs:

```powershell
docker compose logs --tail=80 app
```

View database logs:

```powershell
docker compose logs --tail=80 db
```

Stop the containers:

```powershell
docker compose down
```

Rebuild only the application image without using the build cache:

```powershell
docker compose build --no-cache app
```

Start the project again:

```powershell
docker compose up -d
```

Open the application:

**http://localhost:5000**

## 6. Login Details

Use the following seeded administrator account:

- **Username:** `eswar_123`
- **Password:** `eswar@259522`
-

## 7. Problems Faced and Resolutions

### Problem 1: MariaDB shared library missing

**Error:**
`ImportError: libmariadb.so.3: cannot open shared object file`

**Resolution:** Used a two-stage Dockerfile. The builder stage installs
the MySQL development dependencies required to build the Python MySQL
package. The runtime stage installs `libmariadb3`, which provides the
required shared library.

### Problem 2: Flask-Script compatibility

**Error:** `ModuleNotFoundError: No module named 'flask._compat'`

**Cause:** The installed Flask-Script package uses an internal Flask
module that is not available in modern Flask versions.

**Resolution:** Removed the obsolete Flask-Script dependency from the
Docker application setup and rebuilt the application image.

### Problem 3: Host database port already in use

**Cause:** The initially selected host port was already occupied.

**Resolution:** Changed the host-side database port mapping to
`3308:3306`. MySQL continues to listen on port `3306` inside the Docker
network.

## 10. Important Notes

- The MySQL data is stored in the named Docker volume
  `gym-mysql-data`, so it remains available when containers are
  stopped or recreated.
- `docker compose down` stops and removes the containers and network
  but preserves the named database volume.
- **Do not run `docker compose down -v` unless you intentionally want
  to delete the database volume and its stored data.**
- The `gym.sql` initialization script runs automatically only when
  MySQL initializes an empty data volume. Changing `gym.sql` later
  does not automatically update an already initialized database.
- The Flask application should connect to the database using host `db`
  and port `3306` from inside Docker. Port `3308` is for connections
  from the Windows host.
