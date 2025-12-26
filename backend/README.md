# Ocaña Turística - Backend API

Backend RESTful API desarrollado con Spring Boot.

## Tecnologías
- Java 17
- Spring Boot 3.2.0
- Spring Security + JWT  
- PostgreSQL
- Maven

## Configuración

1. Crear base de datos:
   ```bash
   createdb ocana_turistica
   ```

2. Configurar `src/main/resources/application.properties`

3. Ejecutar:
   ```bash
   mvn spring-boot:run
   ```

API disponible en: http://localhost:8080

## Endpoints

- `POST /api/v1/auth/register` - Registro
- `POST /api/v1/auth/login` - Login
- `GET /api/v1/tourist-spots` - Lugares
- `GET /api/v1/events` - Eventos
- `GET /api/v1/categories` - Categorías

Ver README principal para documentación completa.
