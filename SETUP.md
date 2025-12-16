# 🚀 Guía de Configuración - Ocana Turistica

Esta guía te ayudará a configurar el proyecto completo con backend y frontend.

## 📁 Estructura del Proyecto

```
Helados_Mauricio/
├── app/                          # Frontend Android (Kotlin + Jetpack Compose)
├── backend-springboot/           # Backend Spring Boot (Java) - RECOMENDADO
├── backend-fastapi/              # Backend FastAPI (Python) - Alternativa
└── README.md
```

## 🎯 Opción Recomendada: Spring Boot + Android

Dado tu experiencia con Java/Android, esta es la mejor opción.

### 1️⃣ Configurar Backend (Spring Boot)

#### Requisitos:
- Java 17 o superior
- Maven 3.6+
- PostgreSQL 14+

#### Pasos:

1. **Instalar PostgreSQL:**
   ```bash
   # Windows: Descargar desde https://www.postgresql.org/download/windows/
   # O usar Docker:
   docker run --name postgres-ocana -e POSTGRES_PASSWORD=postgres -p 5432:5432 -d postgres:14
   ```

2. **Crear base de datos:**
   ```sql
   CREATE DATABASE ocana_turistica;
   ```

3. **Configurar variables de entorno:**
   
   Crear archivo `backend-springboot/.env` o configurar en el sistema:
   ```bash
   DB_USERNAME=postgres
   DB_PASSWORD=postgres
   JWT_SECRET=tu-clave-secreta-de-256-bits-cambiar-en-produccion
   FIREBASE_CREDENTIALS_PATH=./firebase-credentials.json
   ```

4. **Ejecutar backend:**
   ```bash
   cd backend-springboot
   mvn spring-boot:run
   ```
   
   El backend estará disponible en: `http://localhost:8000/api/v1`
   - Health Check: `http://localhost:8000/api/v1/health`

### 2️⃣ Configurar Frontend (Android)

#### Requisitos:
- Android Studio Hedgehog (2023.1.1) o superior
- JDK 17
- Android SDK 36

#### Pasos:

1. **Abrir proyecto en Android Studio:**
   - File > Open > Seleccionar carpeta `Helados_Mauricio`
   - Esperar a que Gradle sincronice

2. **Configurar Google Maps API Key:**
   
   a. Obtener API Key desde [Google Cloud Console](https://console.cloud.google.com/)
   
   b. Agregar al archivo `local.properties`:
   ```properties
   MAPS_API_KEY=tu-api-key-aqui
   ```
   
   c. Habilitar las siguientes APIs en Google Cloud:
   - Maps SDK for Android
   - Places API
   - Directions API
   - Geocoding API

3. **Configurar Firebase (Opcional para notificaciones):**
   
   a. Crear proyecto en [Firebase Console](https://console.firebase.google.com/)
   
   b. Agregar app Android
   
   c. Descargar `google-services.json` y colocarlo en `app/`
   
   d. El archivo se agregará automáticamente al build

4. **Configurar URL del backend:**
   
   Editar `app/src/main/java/com/example/ocana_turistica/config/ApiConstants.kt`:
   ```kotlin
   // Para emulador Android
   const val BASE_URL = "http://10.0.2.2:8000/api/v1"
   
   // Para dispositivo físico (cambiar por tu IP local)
   const val BASE_URL = "http://192.168.1.100:8000/api/v1"
   ```

5. **Ejecutar app:**
   - Crear Virtual Device en Android Studio (Tools > Device Manager)
   - Run > Run 'app' o presionar Shift + F10

## 🔄 Opción Alternativa: FastAPI + Android

Si prefieres Python para el backend:

### Configurar Backend (FastAPI)

1. **Crear entorno virtual:**
   ```bash
   cd backend-fastapi
   python -m venv venv
   
   # Windows
   venv\Scripts\activate
   
   # Linux/Mac
   source venv/bin/activate
   ```

2. **Instalar dependencias:**
   ```bash
   pip install -r requirements.txt
   ```

3. **Configurar variables de entorno:**
   
   Crear archivo `.env`:
   ```env
   DATABASE_URL=postgresql://postgres:postgres@localhost:5432/ocana_turistica
   SECRET_KEY=tu-secret-key-cambiar-en-produccion
   FIREBASE_CREDENTIALS_PATH=./firebase-credentials.json
   ```

4. **Ejecutar:**
   ```bash
   uvicorn app.main:app --reload --host 0.0.0.0 --port 8000
   ```

## 🛠️ Herramientas de Desarrollo

### Para Backend:

**VS Code (Recomendado para Spring Boot/FastAPI):**
- Extensiones:
  - Java Extension Pack (Spring Boot)
  - Python (FastAPI)
  - REST Client (para probar APIs)

**IntelliJ IDEA (Alternativa para Spring Boot):**
- Mejor integración con Spring Boot
- Debugging avanzado

### Para Frontend:

**Android Studio:**
- Ya configurado
- Flutter DevTools integrado
- Emuladores integrados

## 📱 Configuración de Dispositivos

### Emulador Android:
- Recomendado: Pixel 7 Pro con API 33
- Configurar en: Tools > Device Manager

### Dispositivo Físico:
1. Habilitar "Opciones de desarrollador"
2. Activar "Depuración USB"
3. Conectar por USB
4. Aceptar autorización en el dispositivo

## 🔗 Comunicación Backend-Frontend

### Desarrollo Local (Solo):

**Backend:**
```bash
# Spring Boot
cd backend-springboot
mvn spring-boot:run

# FastAPI
cd backend-fastapi
uvicorn app.main:app --reload
```

**Frontend:**
- En Android Studio: Run app
- El frontend se conecta automáticamente a `http://10.0.2.2:8000` (emulador)

### Desarrollo en Equipo:

**Backend (Persona 1):**
```bash
# Spring Boot - permitir conexiones externas
mvn spring-boot:run -Dspring-boot.run.arguments=--server.address=0.0.0.0

# FastAPI - ya permite conexiones externas por defecto
uvicorn app.main:app --host 0.0.0.0 --port 8000
```

**Frontend (Persona 2):**
- Obtener IP del backend: `ipconfig` (Windows) o `ifconfig` (Linux/Mac)
- Actualizar `ApiConstants.kt`:
  ```kotlin
  const val BASE_URL = "http://192.168.1.100:8000/api/v1"
  ```

## 🧪 Probar la Configuración

### Backend:
```bash
# Health Check
curl http://localhost:8000/api/v1/health

# O abrir en navegador
http://localhost:8000/api/v1/health
```

### Frontend:
1. Ejecutar app en Android Studio
2. Verificar que se conecta al backend
3. Revisar logs en Logcat

## 📚 Próximos Pasos

1. ✅ Configurar base de datos
2. ✅ Implementar autenticación
3. ✅ Integrar Google Maps
4. ✅ Configurar Room Database (offline-first)
5. ✅ Implementar notificaciones Firebase
6. ✅ Crear modelos de datos
7. ✅ Implementar endpoints del backend

## 🐛 Solución de Problemas

### Backend no inicia:
- Verificar que PostgreSQL esté corriendo
- Verificar variables de entorno
- Revisar logs: `mvn spring-boot:run` o `uvicorn app.main:app --reload`

### Frontend no se conecta al backend:
- Verificar que el backend esté corriendo
- Verificar URL en `ApiConstants.kt`
- Para dispositivo físico, usar IP local en lugar de `10.0.2.2`
- Verificar permisos de Internet en `AndroidManifest.xml`

### Google Maps no funciona:
- Verificar que `MAPS_API_KEY` esté en `local.properties`
- Verificar que las APIs estén habilitadas en Google Cloud
- Verificar restricciones de API Key

## 📞 Soporte

Para más ayuda, consulta:
- [Spring Boot Documentation](https://spring.io/projects/spring-boot)
- [FastAPI Documentation](https://fastapi.tiangolo.com/)
- [Android Developer Guide](https://developer.android.com/)
- [Jetpack Compose](https://developer.android.com/jetpack/compose)

