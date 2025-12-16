# 📋 Especificación del Proyecto - Ocana Turistica

## 🎯 Objetivo

Desarrollar una aplicación móvil de turismo que permita a los usuarios descubrir lugares, crear rutas, compartir contenido y recibir notificaciones personalizadas.

## 🏗️ Arquitectura del Sistema

### Frontend (Android)
- **Lenguaje**: Kotlin
- **UI Framework**: Jetpack Compose
- **Arquitectura**: MVVM (Model-View-ViewModel)
- **Base de datos local**: Room Database (offline-first)
- **Networking**: Retrofit + OkHttp
- **Dependency Injection**: Hilt
- **Maps**: Google Maps SDK + Places API
- **Notificaciones**: Firebase Cloud Messaging

### Backend
- **Opción 1 (Recomendada)**: Spring Boot + Java 17
- **Opción 2 (Alternativa)**: FastAPI + Python 3.11+
- **Base de datos**: PostgreSQL
- **Autenticación**: JWT (JSON Web Tokens)
- **Notificaciones**: Firebase Admin SDK

## 📱 Funcionalidades Principales

### 1. Autenticación y Usuarios
- ✅ Registro de usuarios
- ✅ Login/Logout
- ✅ Perfil de usuario
- ✅ Recuperación de contraseña
- ✅ Moderación de contenido de usuarios

### 2. Geolocalización y Mapas
- ✅ Visualización de mapa interactivo
- ✅ Búsqueda de lugares (Google Places API)
- ✅ Detalles de lugares turísticos
- ✅ Marcadores en el mapa
- ✅ Ubicación actual del usuario

### 3. Rutas y Navegación
- ✅ Crear rutas personalizadas
- ✅ Calcular direcciones (Google Directions API)
- ✅ Guardar rutas favoritas
- ✅ Compartir rutas con otros usuarios

### 4. Contenido de Usuarios
- ✅ Publicar reseñas de lugares
- ✅ Subir fotos de lugares
- ✅ Calificar lugares
- ✅ Sistema de moderación de contenido
- ✅ Reportar contenido inapropiado

### 5. Notificaciones
- ✅ Notificaciones push (Firebase Cloud Messaging)
- ✅ Notificaciones de nuevos lugares cercanos
- ✅ Recordatorios de rutas guardadas
- ✅ Notificaciones de interacciones sociales

### 6. Funcionalidad Offline
- ✅ Sincronización de datos con Room Database
- ✅ Acceso a lugares guardados sin internet
- ✅ Sincronización automática al recuperar conexión

## 🗄️ Modelo de Datos

### Entidades Principales

#### User (Usuario)
- id, email, password (hasheado), nombre, foto, fecha_registro

#### Place (Lugar)
- id, nombre, descripción, latitud, longitud, categoría, rating, fotos

#### Route (Ruta)
- id, usuario_id, nombre, lugares[], fecha_creacion, es_publica

#### Review (Reseña)
- id, usuario_id, lugar_id, rating, comentario, fotos[], fecha

#### Notification (Notificación)
- id, usuario_id, tipo, titulo, mensaje, leida, fecha

## 🔐 Seguridad

### Autenticación
- JWT tokens con expiración de 24 horas
- Refresh tokens para renovación
- Password hashing con BCrypt

### Autorización
- Roles de usuario (admin, moderador, usuario)
- Permisos por endpoint
- Validación de contenido

### Moderación
- Sistema de reportes
- Revisión manual de contenido
- Bloqueo automático de spam

## 🚀 Consideraciones Técnicas

### Escalabilidad
- API RESTful diseñada para crecimiento
- Caché de lugares populares
- Paginación en listados
- Optimización de consultas a base de datos

### Performance
- Lazy loading de imágenes
- Compresión de imágenes
- Caché local en Android
- Optimización de consultas SQL

### Offline-First
- Room Database para almacenamiento local
- Sincronización en background
- Conflict resolution
- Queue de operaciones pendientes

## 📊 APIs Externas

### Google Maps Platform
- **Maps SDK for Android**: Visualización de mapas
- **Places API**: Búsqueda de lugares
- **Directions API**: Cálculo de rutas
- **Geocoding API**: Conversión de direcciones

### Firebase
- **Cloud Messaging**: Notificaciones push
- **Analytics**: Análisis de uso
- **Storage**: Almacenamiento de imágenes (opcional)

## 🧪 Testing

### Frontend
- Unit tests con JUnit
- UI tests con Espresso
- Integration tests

### Backend
- Unit tests
- Integration tests
- API tests con Postman/Insomnia

## 📦 Despliegue

### Backend
- **Desarrollo**: Local (localhost:8000)
- **Producción**: Railway / Render / AWS

### Frontend
- **Desarrollo**: Android Studio Emulator / Dispositivo físico
- **Producción**: Google Play Store

## 🔄 Flujo de Trabajo

### Desarrollo Diario

1. **Backend Developer:**
   - Iniciar servidor local
   - Desarrollar endpoints
   - Probar con Postman
   - Commit cambios

2. **Frontend Developer:**
   - Conectar a backend local/remoto
   - Desarrollar UI
   - Probar en emulador/dispositivo
   - Commit cambios

3. **Integración:**
   - Merge a rama de desarrollo
   - Testing conjunto
   - Deploy a staging

## 📝 Próximas Fases

### Fase 1 (Actual)
- ✅ Configuración inicial del proyecto
- ✅ Estructura de backend y frontend
- ✅ Integración básica

### Fase 2
- Autenticación completa
- Integración de Google Maps
- CRUD básico de lugares

### Fase 3
- Sistema de rutas
- Contenido de usuarios
- Notificaciones

### Fase 4
- Moderación de contenido
- Optimizaciones
- Testing completo
- Deploy a producción

## 🎨 Diseño UI/UX

### Principios
- Material Design 3
- Dark mode support
- Accesibilidad
- Responsive design

### Pantallas Principales
1. Login/Registro
2. Mapa principal
3. Búsqueda de lugares
4. Detalle de lugar
5. Crear ruta
6. Perfil de usuario
7. Configuración

## 📞 Contacto y Soporte

Para preguntas sobre el proyecto, consultar la documentación en:
- `README.md` - Información general
- `SETUP.md` - Guía de configuración
- Documentación de código inline

