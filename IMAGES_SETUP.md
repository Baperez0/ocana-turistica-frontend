# Configuración de Imágenes

## Imágenes Requeridas

Para que la aplicación funcione correctamente con el diseño implementado, necesitas agregar las siguientes imágenes en el directorio `assets/images/`:

### Imágenes de Fondo

1. **ocana_background.jpg**
   - Ubicación: `frontend/assets/images/ocana_background.jpg`
   - Uso: Fondo de las pantallas de Login y Registro
   - Descripción: Imagen panorámica de Ocaña con la catedral y el paisaje
   - Dimensiones recomendadas: 1080x1920px o superior

2. **ocana_hero.jpg**
   - Ubicación: `frontend/assets/images/ocana_hero.jpg`
   - Uso: Header de la página de Inicio y Perfil
   - Descripción: Imagen destacada de Ocaña
   - Dimensiones recomendadas: 1080x500px

## Pasos para Agregar las Imágenes

### 1. Crear el directorio de assets (si no existe)

```bash
cd frontend
mkdir -p assets/images
```

### 2. Agregar las imágenes

Coloca las imágenes descargadas o capturadas de Ocaña en:
- `frontend/assets/images/ocana_background.jpg`
- `frontend/assets/images/ocana_hero.jpg`

### 3. Verificar que pubspec.yaml incluya los assets

El archivo `pubspec.yaml` ya está configurado con:

```yaml
flutter:
  assets:
    - assets/images/
```

### 4. Ejecutar flutter pub get

```bash
flutter pub get
```

## Imágenes Opcionales Recomendadas

Para mejorar la experiencia visual, puedes agregar también:

- **Iconos de categorías personalizados** en `assets/images/icons/`:
  - `cultura_icon.png`
  - `naturaleza_icon.png`
  - `gastronomia_icon.png`
  - `hospedaje_icon.png`
  - `eventos_icon.png`

## Fuentes de Imágenes

Puedes obtener imágenes de Ocaña de:
1. Fotografías propias de la ciudad
2. Banco de imágenes libre de derechos (Unsplash, Pexels)
3. Archivo municipal de Ocaña
4. Turismo de Norte de Santander

## Notas Importantes

- Usa imágenes de alta calidad pero optimizadas para web/móvil
- Formato recomendado: JPG para fotografías, PNG para gráficos con transparencia
- Tamaño de archivo recomendado: < 500KB por imagen
- Asegúrate de tener los derechos de uso de las imágenes

## Modo de Desarrollo sin Imágenes

Si no tienes las imágenes aún, la aplicación funcionará pero mostrará:
- El icono de "imagen no soportada" en lugar de las fotos
- Un color gris de fondo donde debería haber imágenes

Esto no afecta la funcionalidad, solo la apariencia visual.
