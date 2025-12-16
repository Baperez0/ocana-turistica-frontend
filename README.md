# 🗺️ Ocana Turistica

Aplicación móvil de turismo con funcionalidades de geolocalización, rutas, contenido de usuarios y notificaciones push.

## 📋 Descripción

Aplicación desarrollada para ofrecer experiencias turísticas personalizadas con:
- 🗺️ **Geolocalización**: Google Maps SDK + Places API
- 📍 **Rutas y direcciones**: Integración con Google Directions API
- 👥 **Contenido de usuarios**: Sistema de autenticación y moderación
- 🔔 **Notificaciones**: Firebase Cloud Messaging
- 📱 **Offline-first**: Room database para funcionamiento sin internet
- 🚀 **Escalable**: API diseñada para crecimiento futuro

## 🏗️ Arquitectura

### Frontend
- **Tecnología**: Kotlin + Jetpack Compose
- **Base de datos local**: Room
- **Networking**: Retrofit + OkHttp
- **Dependency Injection**: Hilt
- **Maps**: Google Maps SDK
- **Notificaciones**: Firebase Cloud Messaging

### Backend

#### Opción 1: Spring Boot (Recomendado) ⭐
- **Tecnología**: Java 17 + Spring Boot 3.2
- **Base de datos**: PostgreSQL
- **Seguridad**: Spring Security + JWT
- **Notificaciones**: Firebase Admin SDK

#### Opción 2: FastAPI (Alternativa)
- **Tecnología**: Python 3.11+ + FastAPI
- **Base de datos**: PostgreSQL
- **ORM**: SQLAlchemy
- **Seguridad**: JWT con python-jose

## 📁 Estructura del Proyecto

```
Helados_Mauricio/
├── app/                          # Frontend Android
│   ├── src/main/java/com/example/ocana_turistica/
│   │   ├── config/              # Configuración (API, etc.)
│   │   ├── data/                # Data layer (Room, API)
│   │   ├── domain/              # Domain layer (models, use cases)
│   │   ├── ui/                  # UI layer (Compose screens)
│   │   └── di/                  # Dependency Injection (Hilt)
│   └── build.gradle.kts
│
├── backend-springboot/          # Backend Spring Boot
│   ├── src/main/java/com/ocana/turistica/
│   │   ├── config/              # Configuraciones
│   │   ├── controller/          # REST Controllers
│   │   ├── service/             # Business Logic
│   │   ├── repository/          # Data Access
│   │   ├── model/               # Entities
│   │   └── security/            # Security Config
│   └── pom.xml
│
├── backend-fastapi/             # Backend FastAPI (Alternativa)
│   ├── app/
│   │   ├── main.py
│   │   ├── config.py
│   │   ├── models/              # SQLAlchemy Models
│   │   ├── schemas/             # Pydantic Schemas
│   │   ├── routers/             # API Routes
│   │   └── services/            # Business Logic
│   └── requirements.txt
│
└── SETUP.md                     # Guía de configuración detallada
```

## 🚀 Inicio Rápido

### Prerrequisitos

- **Frontend**: Android Studio Hedgehog (2023.1.1+), JDK 17
- **Backend Spring Boot**: Java 17, Maven 3.6+, PostgreSQL 14+
- **Backend FastAPI**: Python 3.11+, PostgreSQL 14+

### Configuración Rápida

1. **Clonar repositorio** (si aplica)

2. **Configurar Backend:**
   ```bash
   # Spring Boot
   cd backend-springboot
   mvn spring-boot:run
   
   # O FastAPI
   cd backend-fastapi
   python -m venv venv
   venv\Scripts\activate  # Windows
   pip install -r requirements.txt
   uvicorn app.main:app --reload
   ```

3. **Configurar Frontend:**
   - Abrir proyecto en Android Studio
   - Configurar `MAPS_API_KEY` en `local.properties`
   - Ejecutar app (Shift + F10)

📖 **Para configuración detallada, ver [SETUP.md](SETUP.md)**

## 🛠️ Tecnologías Utilizadas

### Frontend
- Kotlin 2.0.21
- Jetpack Compose
- Room Database
- Retrofit
- Hilt
- Google Maps SDK
- Firebase Cloud Messaging
- Coroutines & Flow

### Backend (Spring Boot)
- Spring Boot 3.2.0
- Spring Security
- Spring Data JPA
- PostgreSQL
- JWT
- Firebase Admin SDK

### Backend (FastAPI)
- FastAPI 0.104.1
- SQLAlchemy
- PostgreSQL
- Pydantic
- python-jose
- Firebase Admin SDK

## 📱 Características Principales

- ✅ Autenticación de usuarios
- ✅ Búsqueda de lugares turísticos
- ✅ Visualización en mapa
- ✅ Rutas y direcciones
- ✅ Contenido generado por usuarios
- ✅ Moderación de contenido
- ✅ Notificaciones push
- ✅ Funcionamiento offline
- ✅ Sincronización de datos

## 🔧 Desarrollo

### Backend

**Spring Boot:**
```bash
cd backend-springboot
mvn spring-boot:run
# API disponible en http://localhost:8000/api/v1
```

**FastAPI:**
```bash
cd backend-fastapi
uvicorn app.main:app --reload
# API disponible en http://localhost:8000
# Docs en http://localhost:8000/docs
```

### Frontend

1. Abrir en Android Studio
2. Sincronizar Gradle
3. Ejecutar en emulador o dispositivo físico

## 📝 Licencia

Este proyecto es privado.

## 👥 Equipo

Desarrollado para Ocana Turistica.

---

**Nota**: Este proyecto está en desarrollo activo. Consulta [SETUP.md](SETUP.md) para la guía completa de configuración.
