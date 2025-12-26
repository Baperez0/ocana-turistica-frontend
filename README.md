# 🗺️ Ocaña Turística

Aplicación móvil de turismo para descubrir lugares, eventos y experiencias en Ocaña, Colombia.

## 📋 Descripción

Sistema completo de turismo con funcionalidades de:
- 🗺️ **Geolocalización**: Google Maps SDK + Places API
- 📍 **Descubrimiento**: Búsqueda y exploración de lugares turísticos
- 👥 **Contenido de usuarios**: Sistema de reseñas y calificaciones
- 🔔 **Eventos**: Eventos turísticos y actividades
- 📱 **Offline-first**: Funcionamiento sin internet
- 🚀 **Escalable**: Arquitectura lista para crecimiento

## 🏗️ Arquitectura

### 📱 Frontend - Flutter
- **Tecnología**: Flutter + Dart
- **Arquitectura**: Clean Architecture + BLoC
- **Estado**: flutter_bloc
- **Networking**: Dio + Retrofit
- **DI**: GetIt
- **Maps**: Google Maps SDK
- **Storage**: Hive + SharedPreferences

### 🔧 Backend - Spring Boot
- **Tecnología**: Java 17 + Spring Boot 3.2
- **Base de datos**: PostgreSQL
- **Seguridad**: Spring Security + JWT
- **ORM**: JPA/Hibernate
- **API**: RESTful

## 📁 Estructura del Proyecto

```
Helados_Mauricio/
├── backend/                          # Backend Spring Boot
│   └── src/main/java/com/ocana/turistica/
│       ├── config/                   # Configuraciones (Security, CORS)
│       ├── controller/               # REST Controllers
│       ├── service/                  # Business Logic
│       ├── repository/               # Data Access (JPA)
│       ├── model/                    # Entities (User, TouristSpot, etc.)
│       ├── dto/                      # Data Transfer Objects
│       ├── security/                 # Security Config
│       ├── exception/                # Exception Handling
│       └── util/                     # Utilities
│
└── frontend/                         # Frontend Flutter
    └── lib/
        ├── config/                   # App configuration
        ├── core/                     # Core utilities
        ├── data/                     # Data layer
        ├── domain/                   # Domain layer
        ├── presentation/             # UI layer (BLoC + Pages)
        └── injection_container.dart  # Dependency Injection
```

## 🚀 Inicio Rápido

### Prerrequisitos

- **Backend**: JDK 17+, Maven 3.6+, PostgreSQL 14+
- **Frontend**: Flutter SDK 3.0+, Dart 3.0+
- **Otros**: Google Maps API Key

### 1️⃣ Configurar Backend

```bash
cd backend

# Configurar base de datos en application.properties
# src/main/resources/application.properties

# Ejecutar
mvn spring-boot:run

# API disponible en http://localhost:8080/api/v1
```

### 2️⃣ Configurar Frontend

```bash
cd frontend

# Instalar dependencias
flutter pub get

# Generar código
flutter pub run build_runner build --delete-conflicting-outputs

# Configurar Google Maps API Key (ver frontend/README.md)

# Ejecutar
flutter run
```

## 🔑 Configuración

### Backend (application.properties)

```properties
# Database
spring.datasource.url=jdbc:postgresql://localhost:5432/ocana_turistica
spring.datasource.username=tu_usuario
spring.datasource.password=tu_password

# JWT
jwt.secret=tu_secret_key
jwt.expiration=86400000

# CORS
cors.allowed-origins=http://localhost:3000,http://localhost:8100
```

### Frontend (lib/config/constants/api_constants.dart)

```dart
static const String baseUrl = 'http://localhost:8080/api/v1';
```

## 📱 Características Principales

### ✅ Implementado
- ✅ Estructura completa del proyecto (Clean Architecture)
- ✅ Modelos de datos (Backend + Frontend)
- ✅ Configuración de seguridad (JWT + Spring Security)
- ✅ Sistema de autenticación base
- ✅ **TODAS las vistas del diseño (10 pantallas):**
  - Login y Registro
  - Home con categorías
  - Listado de Atractivos
  - Detalle de Atractivo
  - Mapa Interactivo (preparado)
  - Eventos
  - Perfil de Usuario
  - Hoteles
  - Restaurantes
- ✅ Widgets reutilizables (4 componentes)
- ✅ Tema con colores verde dominante
- ✅ Navegación entre pantallas

### 🚧 Por Implementar
- Integración completa Backend-Frontend (llamadas API)
- Google Maps integration (API real)
- Sistema de reseñas funcional
- Sistema de favoritos funcional
- Notificaciones push (Firebase)
- Modo offline completo
- Tests unitarios y de integración
- Upload de imágenes

## 🗄️ Modelo de Datos

### Entidades Principales

- **User**: Usuarios del sistema (turistas, admins, moderadores)
- **TouristSpot**: Lugares turísticos (nombre, ubicación, imágenes, rating)
- **Category**: Categorías de lugares (restaurantes, museos, parques, etc.)
- **Review**: Reseñas de usuarios (rating, comentario, imágenes)
- **Event**: Eventos turísticos (nombre, fecha, ubicación)
- **Favorite**: Lugares favoritos de usuarios

## 🔐 Seguridad

- JWT tokens para autenticación
- Password hashing con BCrypt
- CORS configurado
- Roles de usuario (USER, MODERATOR, ADMIN)
- Validación de entrada

## 🧪 Testing

### Backend
```bash
cd backend
mvn test
```

### Frontend
```bash
cd frontend
flutter test
```

## 📦 Build & Deploy

### Backend
```bash
cd backend
mvn clean package
java -jar target/ocana-turistica-1.0.0.jar
```

### Frontend
```bash
cd frontend

# Android
flutter build apk --release

# iOS
flutter build ios --release
```

## 📚 Documentación Adicional

### Principal
- [PROYECTO.md](PROYECTO.md) - Especificación completa del proyecto
- [SETUP.md](SETUP.md) - Guía de configuración detallada
- [CLEANUP_SUMMARY.md](CLEANUP_SUMMARY.md) - Resumen de limpieza del proyecto

### Backend
- [Backend README](backend/README.md) - Documentación del backend Spring Boot

### Frontend
- [Frontend README](frontend/README.md) - Documentación del frontend Flutter
- [QUICK_START.md](QUICK_START.md) - Guía rápida para ejecutar la app
- [IMPLEMENTATION_SUMMARY.md](IMPLEMENTATION_SUMMARY.md) - Resumen técnico de vistas implementadas
- [IMAGES_SETUP.md](IMAGES_SETUP.md) - Configuración de imágenes

## 🔄 Migraciones Realizadas

### v2.0.0 - Reestructuración del Proyecto
- ✅ Migrado de Android nativo a Flutter
- ✅ Eliminado backend FastAPI (se mantiene solo Spring Boot)
- ✅ Reorganizada estructura de carpetas
- ✅ Implementada Clean Architecture en Flutter
- ✅ Expandida estructura del backend Spring Boot

## 🤝 Contribución

1. Crear rama feature: `git checkout -b feature/nueva-funcionalidad`
2. Hacer commit: `git commit -m 'Agregar nueva funcionalidad'`
3. Push: `git push origin feature/nueva-funcionalidad`
4. Crear Pull Request

## 📝 Changelog

### [2.0.1] - 2024-12-26
- **TODAS las vistas del diseño implementadas (10 pantallas)**
- Widgets reutilizables creados
- Tema actualizado (verde dominante)
- Documentación completa
- Limpieza de archivos innecesarios (Android nativo deprecado)

### [2.0.0] - 2024-12-23
- Migración completa a Flutter
- Consolidación del backend (solo Spring Boot)
- Nueva estructura de proyecto
- Implementación de Clean Architecture

### [1.0.0] - 2024-12-19
- Versión inicial con Android nativo
- Backends Spring Boot y FastAPI

## 📞 Soporte

Para preguntas o problemas, consultar:
- Documentación del backend: `backend/README.md`
- Documentación del frontend: `frontend/README.md`
- Issues del repositorio

## 📄 Licencia

Este proyecto es privado.

## 👥 Equipo

Desarrollado para Ocaña Turística.

---

**Última actualización**: 26 de Diciembre 2024
**Versión**: 2.0.1
**Estado**: ✅ Todas las vistas implementadas - Listo para integración backend
