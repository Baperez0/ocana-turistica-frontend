<h1 align="center">🗺️ Ocaña Turística — App móvil</h1>

<p align="center">App Flutter para descubrir lugares turísticos, hoteles, restaurantes y eventos en Ocaña, Norte de Santander (Colombia).</p>

<p align="center">
  <img src="https://img.shields.io/badge/Flutter-02569B?style=flat-square&logo=flutter&logoColor=white" />
  <img src="https://img.shields.io/badge/Dart-3-0175C2?style=flat-square&logo=dart&logoColor=white" />
  <img src="https://img.shields.io/badge/BLoC-state-blueviolet?style=flat-square" />
  <img src="https://img.shields.io/badge/Google_Maps-4285F4?style=flat-square&logo=googlemaps&logoColor=white" />
</p>

<p align="center">🔧 API: <a href="https://github.com/Baperez0/ocana-turistica-backend">ocana-turistica-backend</a></p>

---

## 📱 Pantallas

| | |
|---|---|
| 🔐 **Acceso** | Splash, login y registro |
| 🏠 **Inicio** | Categorías y lugares destacados |
| 📍 **Lugares** | Listado y detalle de sitios turísticos |
| 🗺️ **Mapa** | Lugares cercanos por ubicación |
| 🔎 **Búsqueda** | Búsqueda de lugares, hoteles y restaurantes |
| 🏨 **Hoteles y restaurantes** | Catálogos con detalle |
| 🎉 **Eventos** | Próximos eventos |
| ❤️ **Favoritos** | Lugares guardados |
| 👤 **Perfil** | Ver y editar perfil |

## 🏗️ Arquitectura

Clean Architecture en tres capas (`data` / `domain` / `presentation`) con **BLoC** para el estado.

| Área | Paquetes |
|---|---|
| Estado | flutter_bloc, equatable |
| Inyección de dependencias | get_it, injectable |
| Red | dio, retrofit |
| Mapas y ubicación | google_maps_flutter, geolocator, geocoding |
| Almacenamiento local | hive, sqflite, shared_preferences |
| UI | google_fonts, cached_network_image, image_picker |

## 🚀 Ejecutar

**Requisitos:** Flutter SDK (Dart ≥ 3.0) y el [backend](https://github.com/Baperez0/ocana-turistica-backend) corriendo.

```bash
git clone https://github.com/Baperez0/ocana-turistica-frontend.git
cd ocana-turistica-frontend/frontend

flutter create .        # genera las carpetas android/ios si no existen
flutter pub get
flutter pub run build_runner build --delete-conflicting-outputs
flutter run
```

La URL de la API se configura en `lib/config/constants/api_constants.dart` (por defecto `http://localhost:8080/api/v1`).

## 📁 Estructura del repositorio

```
frontend/    App Flutter
backend/     Versión anterior del backend (el actual está en ocana-turistica-backend)
*.md         Guías de instalación y notas del proyecto
```
