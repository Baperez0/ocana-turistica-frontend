# 🚀 Guía Completa de Instalación - Ocaña Turística

Esta guía te llevará paso a paso desde cero hasta tener el proyecto completamente funcional.

---

## 📋 TABLA DE CONTENIDOS

1. [Prerrequisitos del Sistema](#1-prerrequisitos-del-sistema)
2. [Instalación del Backend](#2-instalación-del-backend)
3. [Instalación del Frontend](#3-instalación-del-frontend)
4. [Configuración de la Base de Datos](#4-configuración-de-la-base-de-datos)
5. [Configuración de Google Maps](#5-configuración-de-google-maps)
6. [Ejecución del Proyecto](#6-ejecución-del-proyecto)
7. [Verificación](#7-verificación)
8. [Troubleshooting](#8-troubleshooting)

---

## 1️⃣ PRERREQUISITOS DEL SISTEMA

### 🔧 Software Base Requerido

#### A. Java Development Kit (JDK) 17+

**Descargar:**
- Opción 1 (Recomendada): [Oracle JDK 17](https://www.oracle.com/java/technologies/javase/jdk17-archive-downloads.html)
- Opción 2: [OpenJDK 17](https://adoptium.net/temurin/releases/?version=17)

**Instalación:**
1. Descarga el instalador para Windows
2. Ejecuta el instalador
3. Acepta la ruta de instalación predeterminada: `C:\Program Files\Java\jdk-17`
4. Completa la instalación

**Verificar instalación:**
```bash
java -version
# Debe mostrar: java version "17.x.x"

javac -version
# Debe mostrar: javac 17.x.x
```

**Configurar variables de entorno (si no se configuraron automáticamente):**
1. Buscar "Variables de entorno" en Windows
2. En "Variables del sistema" → Nuevo
3. Nombre: `JAVA_HOME`
4. Valor: `C:\Program Files\Java\jdk-17` (la ruta donde instalaste Java)
5. Editar `Path` → Agregar: `%JAVA_HOME%\bin`

---

#### B. Apache Maven 3.6+

**Descargar:**
- [Maven Download](https://maven.apache.org/download.cgi)
- Descargar el archivo `.zip` (Binary zip archive)

**Instalación:**
1. Descargar `apache-maven-3.x.x-bin.zip`
2. Extraer en `C:\Program Files\Apache\maven`
3. Configurar variable de entorno:
   - Nombre: `MAVEN_HOME`
   - Valor: `C:\Program Files\Apache\maven`
4. Agregar a `Path`: `%MAVEN_HOME%\bin`

**Verificar instalación:**
```bash
mvn -version
# Debe mostrar: Apache Maven 3.x.x
```

---

#### C. PostgreSQL 14+

**Descargar:**
- [PostgreSQL para Windows](https://www.postgresql.org/download/windows/)
- Usar el instalador de EDB

**Instalación:**
1. Ejecutar el instalador
2. Configuración recomendada:
   - **Puerto**: 5432 (predeterminado)
   - **Contraseña de superusuario**: `postgres` (o la que prefieras - **ANOTARLA**)
   - **Locale**: Spanish, Colombia
3. Instalar Stack Builder (opcional pero recomendado)
4. Completar instalación

**Verificar instalación:**
1. Abrir pgAdmin 4 (se instala con PostgreSQL)
2. Conectar con la contraseña que configuraste
3. Deberías ver el servidor PostgreSQL funcionando

**Crear la base de datos:**
```sql
-- Opción 1: Desde pgAdmin
-- 1. Click derecho en "Databases" → Create → Database
-- 2. Database name: ocana_turistica
-- 3. Owner: postgres
-- 4. Save

-- Opción 2: Desde terminal (cmd)
psql -U postgres
CREATE DATABASE ocana_turistica;
\q
```

---

#### D. Flutter SDK 3.0+

**Descargar:**
- [Flutter SDK](https://docs.flutter.dev/get-started/install/windows)
- Descargar el `.zip` más reciente

**Instalación:**
1. Extraer en `C:\src\flutter` (o donde prefieras SIN espacios en la ruta)
2. Agregar a `Path`: `C:\src\flutter\bin`

**Verificar instalación:**
```bash
flutter --version
# Debe mostrar: Flutter 3.x.x

flutter doctor
# Te mostrará qué falta por configurar
```

**Instalar Android Studio (necesario para Flutter):**
1. Descargar [Android Studio](https://developer.android.com/studio)
2. Instalar con configuración estándar
3. Abrir Android Studio
4. Tools → SDK Manager → Instalar:
   - Android SDK Platform-Tools
   - Android SDK Build-Tools
   - Android 13.0 (API 33) o superior
5. Tools → AVD Manager → Crear un dispositivo virtual (emulador)

**Configurar Flutter con Android Studio:**
```bash
flutter config --android-studio-dir="C:\Program Files\Android\Android Studio"
flutter doctor --android-licenses
# Aceptar todas las licencias con 'y'
```

---

#### E. Git (Control de versiones)

**Descargar:**
- [Git for Windows](https://git-scm.com/download/win)

**Instalación:**
- Usar configuración predeterminada
- En "Adjusting your PATH environment": Seleccionar "Git from the command line and also from 3rd-party software"

**Verificar:**
```bash
git --version
```

---

#### F. Editor de Código (Recomendado)

**Opción 1: Visual Studio Code**
- [Descargar VS Code](https://code.visualstudio.com/)
- Instalar extensiones:
  - Flutter
  - Dart
  - Java Extension Pack
  - Spring Boot Extension Pack

**Opción 2: IntelliJ IDEA** (ya tienes Android Studio, que es similar)
- Ya tienes configurado el proyecto en `C:\Users\WPOSS\AndroidStudioProjects\Helados_Mauricio`

---

## 2️⃣ INSTALACIÓN DEL BACKEND

### Paso 1: Clonar/Verificar el Proyecto

Ya tienes el proyecto en:
```
C:\Users\WPOSS\AndroidStudioProjects\Helados_Mauricio
```

### Paso 2: Configurar `application.properties`

Editar: `backend/src/main/resources/application.properties`

```properties
# VERIFICAR/AJUSTAR ESTAS LÍNEAS:

# Database Configuration
spring.datasource.url=jdbc:postgresql://localhost:5432/ocana_turistica
spring.datasource.username=postgres
spring.datasource.password=TU_CONTRASEÑA_AQUI  # ← Cambiar por tu contraseña de PostgreSQL

# JWT Configuration (CAMBIAR EN PRODUCCIÓN)
jwt.secret=${JWT_SECRET}
jwt.expiration=86400000  # 24 horas en milisegundos
```

### Paso 3: Instalar Dependencias

Abrir terminal en la carpeta del backend:

```bash
cd C:\Users\WPOSS\AndroidStudioProjects\Helados_Mauricio\backend

# Limpiar y descargar dependencias
mvn clean install

# Esto descargará todas las librerías de Maven (~100-200 MB la primera vez)
# Puede tardar 5-10 minutos
```

### Paso 4: Verificar que compile

```bash
mvn compile
# Debe terminar con: BUILD SUCCESS
```

---

## 3️⃣ INSTALACIÓN DEL FRONTEND

### Paso 1: Instalar Dependencias de Flutter

Abrir terminal en la carpeta del frontend:

```bash
cd C:\Users\WPOSS\AndroidStudioProjects\Helados_Mauricio\frontend

# Instalar dependencias
flutter pub get

# Esto descargará todos los paquetes (~50-100 MB la primera vez)
```

### Paso 2: Generar Código (Build Runner)

```bash
# Generar archivos .g.dart (necesarios para JSON serialization)
flutter pub run build_runner build --delete-conflicting-outputs

# Puede tardar 2-5 minutos
```

### Paso 3: Verificar que compile

```bash
flutter analyze
# Debe mostrar: No issues found!
```

---

## 4️⃣ CONFIGURACIÓN DE LA BASE DE DATOS

### Opción A: Dejar que Hibernate cree las tablas automáticamente

**Ya está configurado en `application.properties`:**
```properties
spring.jpa.hibernate.ddl-auto=update
```

Esto creará las tablas automáticamente cuando ejecutes el backend por primera vez.

### Opción B: Script SQL manual (Opcional)

Si prefieres crear las tablas manualmente, puedes crear un archivo `schema.sql` en `backend/src/main/resources/`:

```sql
-- Este script es OPCIONAL, Hibernate lo hará automáticamente
CREATE TABLE users (
    id BIGSERIAL PRIMARY KEY,
    email VARCHAR(255) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    phone VARCHAR(20),
    role VARCHAR(20),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE categories (
    id BIGSERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    icon VARCHAR(50)
);

CREATE TABLE tourist_spots (
    id BIGSERIAL PRIMARY KEY,
    name VARCHAR(200) NOT NULL,
    description TEXT,
    latitude DOUBLE PRECISION,
    longitude DOUBLE PRECISION,
    address VARCHAR(255),
    phone VARCHAR(20),
    website VARCHAR(255),
    opening_hours VARCHAR(100),
    entrance_fee VARCHAR(50),
    rating DECIMAL(3,2),
    category_id BIGINT REFERENCES categories(id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE reviews (
    id BIGSERIAL PRIMARY KEY,
    rating INTEGER NOT NULL,
    comment TEXT,
    user_id BIGINT REFERENCES users(id),
    spot_id BIGINT REFERENCES tourist_spots(id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE events (
    id BIGSERIAL PRIMARY KEY,
    name VARCHAR(200) NOT NULL,
    description TEXT,
    start_date TIMESTAMP,
    end_date TIMESTAMP,
    location VARCHAR(255),
    spot_id BIGINT REFERENCES tourist_spots(id)
);

CREATE TABLE favorites (
    id BIGSERIAL PRIMARY KEY,
    user_id BIGINT REFERENCES users(id),
    spot_id BIGINT REFERENCES tourist_spots(id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(user_id, spot_id)
);
```

---

## 5️⃣ CONFIGURACIÓN DE GOOGLE MAPS

### Paso 1: Obtener API Key de Google Maps

1. Ir a [Google Cloud Console](https://console.cloud.google.com/)
2. Crear un proyecto nuevo o seleccionar uno existente
3. Habilitar las siguientes APIs:
   - Maps SDK for Android
   - Maps SDK for iOS
   - Places API
   - Geocoding API
4. Ir a "Credenciales" → "Crear credenciales" → "Clave de API"
5. **COPIAR LA API KEY** (algo como: `AIzaSyXxxxxxxxxxxxxxxxxxxxxxxxxxxxx`)

### Paso 2: Configurar la API Key en Android

Editar: `frontend/android/app/src/main/AndroidManifest.xml`

Agregar dentro de `<application>`:

```xml
<meta-data
    android:name="com.google.android.geo.API_KEY"
    android:value="TU_API_KEY_AQUI"/>
```

### Paso 3: Configurar la API Key en iOS

Editar: `frontend/ios/Runner/AppDelegate.swift`

```swift
import UIKit
import Flutter
import GoogleMaps  // ← Agregar

@UIApplicationMain
@objc class AppDelegate: FlutterAppDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    GMSServices.provideAPIKey("TU_API_KEY_AQUI")  // ← Agregar
    GeneratedPluginRegistrant.register(with: self)
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }
}
```

### Paso 4: Configurar URL del Backend

Editar: `frontend/lib/config/constants/api_constants.dart`

```dart
class ApiConstants {
  // Cambiar según dónde esté tu backend
  static const String baseUrl = 'http://localhost:8080/api/v1';  // Para emulador Android
  // static const String baseUrl = 'http://10.0.2.2:8080/api/v1';  // Para dispositivo físico en misma red
}
```

---

## 6️⃣ EJECUCIÓN DEL PROYECTO

### Paso 1: Iniciar PostgreSQL

PostgreSQL debería estar corriendo automáticamente como servicio. Verificar:

1. Presiona `Win + R` → escribe `services.msc`
2. Buscar "postgresql-x64-14" (o tu versión)
3. Estado debe ser "En ejecución"
4. Si no, click derecho → Iniciar

### Paso 2: Ejecutar el Backend

**Opción A: Desde terminal**
```bash
cd C:\Users\WPOSS\AndroidStudioProjects\Helados_Mauricio\backend
mvn spring-boot:run
```

**Opción B: Desde IntelliJ IDEA / Android Studio**
1. Abrir el proyecto
2. Encontrar `OcanaTuristicaApplication.java`
3. Click derecho → Run 'OcanaTuristicaApplication'

**Verificar que está corriendo:**
- Deberías ver en la consola: `Started OcanaTuristicaApplication in X seconds`
- Abrir navegador: http://localhost:8080/api/v1/health
- Debería responder: `{"status": "UP"}`

### Paso 3: Ejecutar el Frontend

**Desde terminal:**
```bash
cd C:\Users\WPOSS\AndroidStudioProjects\Helados_Mauricio\frontend

# Iniciar emulador Android (si usas emulador)
flutter emulators --launch <nombre_emulador>

# O conectar dispositivo físico y habilitar "Depuración USB"

# Ejecutar la app
flutter run
```

**Desde Android Studio / VS Code:**
1. Abrir el proyecto frontend
2. Seleccionar dispositivo (emulador o físico)
3. Presionar `F5` o click en el botón "Run"

---

## 7️⃣ VERIFICACIÓN

### ✅ Checklist de Verificación

**Backend:**
- [ ] PostgreSQL corriendo en puerto 5432
- [ ] Base de datos `ocana_turistica` creada
- [ ] Backend corriendo en http://localhost:8080
- [ ] Endpoint health responde: http://localhost:8080/api/v1/health
- [ ] Consola muestra: "Started OcanaTuristicaApplication"

**Frontend:**
- [ ] Flutter SDK instalado correctamente
- [ ] Dependencias descargadas (`flutter pub get` exitoso)
- [ ] Código generado (`build_runner` exitoso)
- [ ] Emulador/Dispositivo conectado
- [ ] App se ejecuta sin errores de compilación
- [ ] Se ve la pantalla de Splash → Login

**Integración:**
- [ ] Frontend puede comunicarse con Backend
- [ ] Registro de usuario funciona
- [ ] Login funciona
- [ ] Navegación entre pantallas funciona

---

## 8️⃣ TROUBLESHOOTING

### ❌ Problema: "java: command not found"

**Solución:**
- Verificar que `JAVA_HOME` esté configurado
- Verificar que `%JAVA_HOME%\bin` esté en `Path`
- Reiniciar terminal/cmd después de configurar variables

### ❌ Problema: "mvn: command not found"

**Solución:**
- Verificar que `MAVEN_HOME` esté configurado
- Verificar que `%MAVEN_HOME%\bin` esté en `Path`
- Reiniciar terminal

### ❌ Problema: "Connection refused" al conectar a PostgreSQL

**Solución:**
- Verificar que PostgreSQL esté corriendo (`services.msc`)
- Verificar puerto 5432 en `application.properties`
- Verificar usuario y contraseña en `application.properties`
- Verificar que la base de datos `ocana_turistica` exista

### ❌ Problema: "Unable to connect to localhost:8080" desde el frontend

**Solución:**
- Para emulador Android: usar `http://10.0.2.2:8080/api/v1`
- Para dispositivo físico: usar IP de tu PC (ej: `http://192.168.1.100:8080/api/v1`)
- Verificar que el backend esté corriendo
- Verificar configuración CORS en `CorsConfig.java`

### ❌ Problema: "Gradle build failed" en Flutter

**Solución:**
```bash
cd frontend/android
./gradlew clean
cd ../..
flutter clean
flutter pub get
flutter run
```

### ❌ Problema: Google Maps no muestra el mapa

**Solución:**
- Verificar que la API Key esté correctamente configurada
- Verificar que las APIs estén habilitadas en Google Cloud Console
- Verificar que la API Key no tenga restricciones que bloqueen tu app

### ❌ Problema: "BUILD FAILED" en Maven

**Solución:**
```bash
# Limpiar caché de Maven
mvn clean

# Forzar actualización de dependencias
mvn clean install -U

# Si persiste, borrar repositorio local y volver a descargar
# Eliminar: C:\Users\WPOSS\.m2\repository
# Ejecutar: mvn clean install
```

---

## 📱 EJECUTAR EN DISPOSITIVO FÍSICO (ANDROID)

1. Habilitar "Opciones de desarrollador" en el teléfono:
   - Ajustes → Acerca del teléfono → Tocar 7 veces en "Número de compilación"

2. Habilitar "Depuración USB":
   - Ajustes → Opciones de desarrollador → Depuración USB (activar)

3. Conectar teléfono a PC con cable USB

4. Autorizar en el teléfono cuando aparezca el popup

5. Verificar conexión:
```bash
flutter devices
# Debe aparecer tu dispositivo
```

6. Ejecutar:
```bash
flutter run
```

---

## 🌐 DESPLIEGUE EN RED LOCAL

Para que otros dispositivos en tu red puedan usar la app:

1. Obtener tu IP local:
```bash
ipconfig
# Buscar "Dirección IPv4" de tu adaptador de red activo (ej: 192.168.1.100)
```

2. Actualizar `api_constants.dart`:
```dart
static const String baseUrl = 'http://192.168.1.100:8080/api/v1';
```

3. Actualizar CORS en backend (`CorsConfig.java`):
```java
configuration.setAllowedOrigins(Arrays.asList(
    "http://localhost:*",
    "http://192.168.*.*:*",  // Ya está configurado
    "http://10.0.*.*:*"      // Ya está configurado
));
```

4. Asegurarse de que el firewall de Windows permita conexiones al puerto 8080

---

## 📚 RECURSOS ADICIONALES

- [Documentación Flutter](https://docs.flutter.dev/)
- [Documentación Spring Boot](https://spring.io/projects/spring-boot)
- [PostgreSQL Docs](https://www.postgresql.org/docs/)
- [Google Maps Flutter](https://pub.dev/packages/google_maps_flutter)

---

## ✅ RESUMEN DE DESCARGAS

| Software | Tamaño Aprox | Link |
|----------|--------------|------|
| JDK 17 | ~150 MB | https://adoptium.net/temurin/releases/ |
| Maven | ~10 MB | https://maven.apache.org/download.cgi |
| PostgreSQL | ~250 MB | https://www.postgresql.org/download/ |
| Flutter SDK | ~1.5 GB | https://docs.flutter.dev/get-started/install |
| Android Studio | ~1 GB | https://developer.android.com/studio |
| Git | ~50 MB | https://git-scm.com/download/win |
| VS Code (opcional) | ~100 MB | https://code.visualstudio.com/ |

**Espacio total necesario:** ~3-4 GB (más espacio para emuladores Android: ~5-10 GB adicionales)

---

## 🎯 ORDEN RECOMENDADO DE INSTALACIÓN

1. ✅ Java JDK 17
2. ✅ Maven
3. ✅ PostgreSQL (y crear base de datos)
4. ✅ Git
5. ✅ Flutter SDK
6. ✅ Android Studio (con SDK y emulador)
7. ✅ Configurar variables de entorno
8. ✅ Reiniciar PC (para que las variables de entorno se apliquen)
9. ✅ Instalar dependencias del backend (`mvn clean install`)
10. ✅ Instalar dependencias del frontend (`flutter pub get`)
11. ✅ Configurar Google Maps API Key
12. ✅ Ejecutar backend
13. ✅ Ejecutar frontend

---

**Última actualización**: 26 de Diciembre 2024
**Versión del proyecto**: 2.0.1

**¿Dudas?** Consulta la documentación adicional en la raíz del proyecto.
