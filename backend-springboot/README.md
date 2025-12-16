# Backend - Spring Boot

Backend API para la aplicación de turismo Ocana Turistica.

## Tecnologías

- **Spring Boot 3.2.0**
- **Java 17**
- **PostgreSQL**
- **Spring Security + JWT**
- **Firebase Admin SDK** (para notificaciones push)
- **Spring Data JPA**

## Configuración

### 1. Requisitos previos

- Java 17 o superior
- Maven 3.6+
- PostgreSQL 14+

### 2. Base de datos

```sql
CREATE DATABASE ocana_turistica;
```

### 3. Variables de entorno

Crear archivo `.env` o configurar variables de entorno:

```bash
DB_USERNAME=postgres
DB_PASSWORD=postgres
JWT_SECRET=***REMOVED***
FIREBASE_CREDENTIALS_PATH=./firebase-credentials.json
```

### 4. Firebase (Opcional para notificaciones)

1. Descargar `firebase-credentials.json` desde Firebase Console
2. Colocar en la raíz del proyecto backend-springboot

### 5. Ejecutar

```bash
# Desarrollo
mvn spring-boot:run

# O compilar y ejecutar
mvn clean package
java -jar target/turistica-backend-1.0.0.jar
```

## Endpoints

- **Health Check**: `GET http://localhost:8000/api/v1/health`
- **API Docs**: `http://localhost:8000/api/v1/docs` (cuando se configure Swagger)

## Estructura del proyecto

```
backend-springboot/
├── src/
│   ├── main/
│   │   ├── java/com/ocana/turistica/
│   │   │   ├── config/          # Configuraciones (CORS, Security, etc.)
│   │   │   ├── controller/      # Controladores REST
│   │   │   ├── service/         # Lógica de negocio
│   │   │   ├── repository/      # Repositorios JPA
│   │   │   ├── model/           # Entidades
│   │   │   ├── dto/             # Data Transfer Objects
│   │   │   └── security/        # Configuración de seguridad
│   │   └── resources/
│   │       └── application.yml  # Configuración
│   └── test/
└── pom.xml
```

## Desarrollo

### Hot Reload

Con Spring Boot DevTools, los cambios se recargan automáticamente.

### Testing

```bash
mvn test
```

## Despliegue

### Railway / Render

1. Conectar repositorio
2. Configurar variables de entorno
3. Configurar PostgreSQL
4. Deploy automático

