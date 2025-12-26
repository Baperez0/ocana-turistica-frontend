# Ocaña Turística - Frontend (Flutter)

Aplicación móvil de turismo desarrollada con Flutter.

> **📚 Documentación Adicional**:
> - [QUICK_START.md](../QUICK_START.md) - Guía rápida para ejecutar la app
> - [IMPLEMENTATION_SUMMARY.md](../IMPLEMENTATION_SUMMARY.md) - Resumen técnico de implementación
> - [IMAGES_SETUP.md](../IMAGES_SETUP.md) - Configuración de imágenes

## 📱 Características

- Autenticación de usuarios (login/registro)
- Exploración de lugares turísticos
- Búsqueda y filtrado de lugares
- Visualización en mapa con Google Maps
- Sistema de reseñas y calificaciones
- Eventos turísticos
- Favoritos
- Modo offline

## 🏗️ Arquitectura

El proyecto sigue **Clean Architecture** con las siguientes capas:

### 📂 Estructura de Carpetas

```
lib/
├── config/                  # Configuración de la app
│   ├── routes/             # Navegación
│   ├── theme/              # Temas y estilos
│   └── constants/          # Constantes
│
├── core/                    # Núcleo de la aplicación
│   ├── errors/             # Manejo de errores
│   ├── network/            # Cliente HTTP (Dio)
│   ├── usecases/           # Casos de uso base
│   └── utils/              # Utilidades
│
├── data/                    # Capa de datos
│   ├── datasources/        # Fuentes de datos (API, local)
│   ├── models/             # Modelos de datos
│   └── repositories/       # Implementación de repositorios
│
├── domain/                  # Capa de dominio
│   ├── entities/           # Entidades del negocio
│   ├── repositories/       # Interfaces de repositorios
│   └── usecases/           # Casos de uso
│
├── presentation/            # Capa de presentación
│   ├── bloc/               # Estado (BLoC)
│   ├── pages/              # Pantallas
│   └── widgets/            # Widgets reutilizables
│
├── injection_container.dart # Dependency Injection
└── main.dart               # Punto de entrada
```

## 🚀 Configuración

### Prerrequisitos

- Flutter SDK >= 3.0.0
- Dart SDK >= 3.0.0
- Android Studio / VS Code
- Google Maps API Key

### Instalación

1. **Instalar dependencias:**
   ```bash
   flutter pub get
   ```

2. **Configurar Google Maps API Key:**

   **Android** (`android/app/src/main/AndroidManifest.xml`):
   ```xml
   <meta-data
       android:name="com.google.android.geo.API_KEY"
       android:value="YOUR_API_KEY"/>
   ```

   **iOS** (`ios/Runner/AppDelegate.swift`):
   ```swift
   GMSServices.provideAPIKey("YOUR_API_KEY")
   ```

3. **Generar código (Retrofit, JSON Serializable):**
   ```bash
   flutter pub run build_runner build --delete-conflicting-outputs
   ```

4. **Ejecutar la aplicación:**
   ```bash
   flutter run
   ```

## 📦 Dependencias Principales

- **flutter_bloc**: Manejo de estado
- **dio**: Cliente HTTP
- **retrofit**: Type-safe REST client
- **get_it**: Dependency Injection
- **google_maps_flutter**: Integración con Google Maps
- **geolocator**: Geolocalización
- **hive**: Base de datos local
- **dartz**: Programación funcional

## 🧪 Testing

```bash
# Ejecutar todos los tests
flutter test

# Ejecutar tests con coverage
flutter test --coverage
```

## 🔨 Build

### Android

```bash
flutter build apk --release
# o
flutter build appbundle --release
```

### iOS

```bash
flutter build ios --release
```

## 📝 Convenciones de Código

- Seguir las guías de estilo de Dart: https://dart.dev/guides/language/effective-dart
- Usar `flutter analyze` antes de hacer commit
- Documentar funciones y clases complejas
- Escribir tests para casos de uso críticos

## 🔧 Troubleshooting

### Error: Google Maps no se muestra
- Verificar que la API Key esté configurada correctamente
- Asegurar que la API de Maps esté habilitada en Google Cloud Console

### Error: Dependencias no se instalan
```bash
flutter clean
flutter pub get
```

### Error: Build fallido
```bash
flutter clean
flutter pub get
flutter pub run build_runner build --delete-conflicting-outputs
```

## 📱 Pantallas

- **Splash**: Pantalla de inicio
- **Login/Registro**: Autenticación
- **Home**: Lista de lugares turísticos
- **Detalle de Lugar**: Información completa del lugar
- **Mapa**: Visualización de lugares en mapa
- **Búsqueda**: Buscar lugares
- **Favoritos**: Lugares guardados
- **Eventos**: Eventos turísticos
- **Perfil**: Perfil del usuario

## 🤝 Contribución

1. Crear rama feature: `git checkout -b feature/nueva-funcionalidad`
2. Hacer commit: `git commit -m 'Agregar nueva funcionalidad'`
3. Push a la rama: `git push origin feature/nueva-funcionalidad`
4. Crear Pull Request

## 📄 Licencia

Este proyecto es privado.

## 👥 Equipo

Desarrollado para Ocaña Turística.
