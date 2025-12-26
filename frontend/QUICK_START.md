# Guía Rápida de Inicio - Frontend Flutter

## ✅ Estado del Proyecto

**Todas las vistas del diseño han sido implementadas exitosamente**

---

## 🚀 Cómo Ejecutar la Aplicación

### 1. Instalar Dependencias

```bash
cd frontend
flutter pub get
```

### 2. Generar Código (Opcional - para cuando conectes con backend)

```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

### 3. Ejecutar en Emulador o Dispositivo

```bash
# Para Android
flutter run

# Para iOS
flutter run

# Para web (desarrollo)
flutter run -d chrome
```

---

## 📸 Agregar Imágenes de Fondo

**IMPORTANTE:** Para que las pantallas se vean como en el diseño, necesitas agregar 2 imágenes:

1. **ocana_background.jpg** → `frontend/assets/images/ocana_background.jpg`
   - Usada en Login y Registro
   - Imagen panorámica de Ocaña

2. **ocana_hero.jpg** → `frontend/assets/images/ocana_hero.jpg`
   - Usada en Home y Perfil
   - Imagen destacada de Ocaña

**Nota:** Si no agregas las imágenes, verás un ícono de "imagen no disponible", pero la funcionalidad seguirá trabajando.

Ver `IMAGES_SETUP.md` para más detalles.

---

## 🎨 Pantallas Disponibles

### Pantallas de Autenticación
1. **Login** - Pantalla de inicio de sesión
   - Email y contraseña
   - Botón de Facebook
   - Link a registro

2. **Registro** - Crear nueva cuenta
   - Nombre, email, contraseña
   - Validación de campos
   - Términos y condiciones

### Pantallas Principales
3. **Home** - Página de inicio
   - Header con imagen
   - Barra de búsqueda
   - 5 categorías circulares
   - Atractivos destacados
   - Bottom navigation

4. **Listado de Atractivos**
   - Filtros (Cultura, Cerca, Popular)
   - Búsqueda
   - Lista de lugares turísticos

5. **Detalle de Atractivo**
   - Galería de imágenes
   - Información completa
   - Ubicación, horario, precio
   - Botones de acción

6. **Mapa Interactivo**
   - Placeholder para Google Maps
   - Filtros en barra superior
   - Botón "Cómo llegar"

7. **Eventos**
   - Lista de eventos
   - Cards con fecha y ubicación

8. **Perfil**
   - Foto de perfil
   - Favoritos
   - Historial
   - Preferencias

9. **Hoteles**
   - Búsqueda de hoteles
   - Filtros
   - Precios, rating, distancia

10. **Restaurantes**
    - Búsqueda de restaurantes
    - Filtros
    - Precios, rating, distancia

---

## 🔧 Personalización

### Cambiar Colores

Edita: `lib/config/theme/app_colors.dart`

```dart
static const Color primary = Color(0xFF4CAF50); // Verde principal
static const Color primaryDark = Color(0xFF388E3C); // Verde oscuro
```

### Cambiar Textos

Los textos están hardcoded en cada pantalla. Para cambiarlos:
1. Abre el archivo de la página correspondiente en `lib/presentation/pages/`
2. Busca el texto
3. Modifica el string

**Próximamente:** Sistema de internacionalización (i18n) para múltiples idiomas.

---

## 🐛 Solución de Problemas

### Error: "Asset not found"
**Solución:** Asegúrate de que:
1. El directorio `assets/images/` existe
2. Ejecutaste `flutter pub get`
3. Las rutas de imagen en el código coinciden con las reales

### Error: "Navigator operation requested with a context..."
**Solución:** Esto es normal si intentas navegar sin tener las rutas configuradas. Las pantallas están implementadas pero la navegación completa requiere configuración adicional.

### Imágenes no cargan desde internet
**Solución:** Verifica tu conexión a internet. Las imágenes placeholder usan `https://via.placeholder.com`

### Error en build_runner
**Solución:**
```bash
flutter clean
flutter pub get
flutter pub run build_runner build --delete-conflicting-outputs
```

---

## 📱 Navegación entre Pantallas

### Actualmente
- Las pantallas existen pero no todas están conectadas en el router
- Algunos botones tienen TODOs para implementación futura

### Para Navegar Manualmente
Puedes cambiar la pantalla inicial en `main.dart` o crear rutas temporales.

**Ejemplo:**
```dart
// En main.dart
home: LoginPage(),  // Cambia esto por cualquier pantalla
```

Pantallas disponibles para probar:
- `LoginPage()`
- `RegisterPage()`
- `HomePage()`
- `TouristSpotsListPage()`
- `TouristSpotDetailPage()`
- `MapPage()`
- `EventsPage()`
- `ProfilePage()`
- `HotelsPage()`
- `RestaurantsPage()`

---

## 🔄 Próximos Pasos de Desarrollo

1. **Conectar con Backend**
   - Implementar llamadas API
   - Conectar BLoCs con servicios
   - Manejar autenticación JWT

2. **Completar Navegación**
   - Configurar rutas en el router
   - Conectar todos los botones
   - Implementar deep linking

3. **Agregar Google Maps**
   - Obtener API key de Google Maps
   - Integrar el mapa en MapPage
   - Implementar markers y rutas

4. **Implementar Funcionalidades**
   - Sistema de favoritos
   - Compartir contenido
   - Reseñas y ratings
   - Notificaciones

5. **Optimización**
   - Caché de imágenes
   - Modo offline
   - Performance
   - Testing

---

## 📚 Documentación Adicional

- `IMPLEMENTATION_SUMMARY.md` - Resumen completo de todo lo implementado
- `IMAGES_SETUP.md` - Guía para configurar imágenes
- `README.md` - Documentación general del proyecto
- `PROYECTO.md` - Especificaciones del proyecto
- `SETUP.md` - Configuración inicial

---

## 💡 Tips

1. **Hot Reload:** Usa `r` en la terminal para recargar cambios sin reiniciar
2. **Hot Restart:** Usa `R` para reiniciar la app completamente
3. **Inspector:** Usa el inspector de Flutter DevTools para debug visual
4. **Logs:** Los errores y warnings aparecen en la terminal

---

## ✨ ¡Listo!

Tu aplicación está lista para:
- ✅ Probar todas las pantallas visualmente
- ✅ Agregar imágenes reales de Ocaña
- ✅ Conectar con el backend Spring Boot
- ✅ Implementar la lógica de negocio
- ✅ Comenzar el testing

**¡Disfruta desarrollando! 🚀**
