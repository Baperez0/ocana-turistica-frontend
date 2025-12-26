import 'package:flutter/material.dart';
import '../../../config/theme/app_colors.dart';
import '../../widgets/common/filter_chip_widget.dart';
import '../../widgets/common/search_bar_widget.dart';

class TouristSpotsListPage extends StatefulWidget {
  const TouristSpotsListPage({super.key});

  @override
  State<TouristSpotsListPage> createState() => _TouristSpotsListPageState();
}

class _TouristSpotsListPageState extends State<TouristSpotsListPage> {
  String _selectedFilter = 'Cultura';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Listado de Atractivos',
          style: TextStyle(color: Colors.white),
        ),
      ),
      body: Column(
        children: [
          // Filtros y búsqueda
          Container(
            color: Colors.white,
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                // Chips de filtros
                Row(
                  children: [
                    FilterChipWidget(
                      label: 'Cultura',
                      icon: Icons.church,
                      isSelected: _selectedFilter == 'Cultura',
                      onTap: () {
                        setState(() {
                          _selectedFilter = 'Cultura';
                        });
                      },
                    ),
                    const SizedBox(width: 8),
                    FilterChipWidget(
                      label: 'Cerca',
                      icon: Icons.location_on,
                      isSelected: _selectedFilter == 'Cerca',
                      onTap: () {
                        setState(() {
                          _selectedFilter = 'Cerca';
                        });
                      },
                    ),
                    const SizedBox(width: 8),
                    FilterChipWidget(
                      label: 'Popular',
                      isSelected: _selectedFilter == 'Popular',
                      onTap: () {
                        setState(() {
                          _selectedFilter = 'Popular';
                        });
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                // Barra de búsqueda
                SearchBarWidget(
                  hintText: '¿Qué quieres visitar?',
                ),
              ],
            ),
          ),

          // Lista de atractivos
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: 4, // Placeholder
              itemBuilder: (context, index) {
                return _buildTouristSpotCard(
                  context,
                  index,
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTouristSpotCard(BuildContext context, int index) {
    final spots = [
      {
        'name': 'Cerro de la Cruz',
        'description': 'Histórico mirador con cruz monumental',
        'rating': 4,
      },
      {
        'name': 'Parque Nacional Tamá',
        'description': 'Bellos paisajes y senderos naturales',
        'rating': 4,
      },
      {
        'name': 'Catedral de Santa Ena',
        'description': 'Hermosa Iglesia colonial',
        'rating': 4,
      },
      {
        'name': 'Plaza Principal',
        'description': 'Centro histórico de la ciudad',
        'rating': 5,
      },
    ];

    final spot = spots[index % spots.length];

    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Imagen
          ClipRRect(
            borderRadius: const BorderRadius.vertical(
              top: Radius.circular(12),
            ),
            child: Stack(
              children: [
                Image.network(
                  'https://via.placeholder.com/400x200',
                  height: 180,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      height: 180,
                      color: AppColors.greyLight,
                      child: const Icon(
                        Icons.image_not_supported,
                        size: 50,
                        color: AppColors.grey,
                      ),
                    );
                  },
                ),
                // Gradient overlay
                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child: Container(
                    height: 80,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Colors.black.withOpacity(0.7),
                        ],
                      ),
                    ),
                  ),
                ),
                // Título y rating sobre la imagen
                Positioned(
                  bottom: 12,
                  left: 12,
                  right: 12,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        spot['name'] as String,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: List.generate(5, (starIndex) {
                          return Icon(
                            starIndex < (spot['rating'] as int)
                                ? Icons.star
                                : Icons.star_border,
                            color: Colors.amber,
                            size: 16,
                          );
                        }),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          // Descripción
          Padding(
            padding: const EdgeInsets.all(12),
            child: Text(
              spot['description'] as String,
              style: const TextStyle(
                color: AppColors.textSecondary,
                fontSize: 13,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
