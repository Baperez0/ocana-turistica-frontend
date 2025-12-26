import 'package:flutter/material.dart';
import '../../../config/theme/app_colors.dart';
import '../../widgets/common/filter_chip_widget.dart';
import '../../widgets/common/search_bar_widget.dart';

class RestaurantsPage extends StatefulWidget {
  const RestaurantsPage({super.key});

  @override
  State<RestaurantsPage> createState() => _RestaurantsPageState();
}

class _RestaurantsPageState extends State<RestaurantsPage> {
  String _selectedFilter = 'Cerca';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        title: const Text(
          'Restaurantes',
          style: TextStyle(color: Colors.white),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.home, color: Colors.white),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.video_library, color: Colors.white),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.favorite_border, color: Colors.white),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.filter_list, color: Colors.white),
            onPressed: () {},
          ),
        ],
      ),
      body: Column(
        children: [
          // Búsqueda y filtros
          Container(
            color: Colors.white,
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                SearchBarWidget(
                  hintText: 'Buscar restaurantes...',
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    FilterChipWidget(
                      label: 'Cerca',
                      icon: Icons.location_on,
                      isSelected: _selectedFilter == 'Cerca',
                      onTap: () {
                        setState(() => _selectedFilter = 'Cerca');
                      },
                    ),
                    const SizedBox(width: 8),
                    FilterChipWidget(
                      label: 'Filtro',
                      icon: Icons.filter_list,
                      isSelected: _selectedFilter == 'Filtro',
                      onTap: () {
                        setState(() => _selectedFilter = 'Filtro');
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Lista de restaurantes
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: 2,
              itemBuilder: (context, index) => _buildRestaurantCard(index),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRestaurantCard(int index) {
    final restaurants = [
      {
        'name': 'Restaurante La Casona',
        'description': 'Cotel iniciaron traditionella y delección.',
        'distance': '100m',
        'time': '200m',
        'price': 'Desde \$20.000',
        'rating': 4,
      },
      {
        'name': 'Café y Pasteleria Aroma',
        'description': 'Coma mfhañas alternatorsas y ubicacion.',
        'distance': '300m',
        'time': '200m',
        'price': 'Desde \$10.000',
        'rating': 5,
      },
    ];

    final restaurant = restaurants[index];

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
            child: Image.network(
              'https://via.placeholder.com/400x180',
              height: 180,
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  height: 180,
                  color: AppColors.greyLight,
                  child: const Icon(
                    Icons.restaurant,
                    size: 50,
                    color: AppColors.grey,
                  ),
                );
              },
            ),
          ),
          // Información
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        restaurant['name'] as String,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: AppColors.textPrimary,
                        ),
                      ),
                    ),
                    Text(
                      restaurant['price'] as String,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: AppColors.primary,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Row(
                  children: List.generate(5, (i) {
                    return Icon(
                      i < (restaurant['rating'] as int)
                          ? Icons.star
                          : Icons.star_border,
                      color: Colors.amber,
                      size: 16,
                    );
                  }),
                ),
                const SizedBox(height: 4),
                Text(
                  restaurant['description'] as String,
                  style: const TextStyle(
                    fontSize: 13,
                    color: AppColors.textSecondary,
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Icon(
                      Icons.location_on,
                      size: 16,
                      color: AppColors.primary,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      restaurant['distance'] as String,
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppColors.textSecondary,
                      ),
                    ),
                    const SizedBox(width: 12),
                    const Icon(
                      Icons.access_time,
                      size: 16,
                      color: AppColors.primary,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      restaurant['time'] as String,
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppColors.textSecondary,
                      ),
                    ),
                    const Spacer(),
                    TextButton.icon(
                      onPressed: () {},
                      icon: const Icon(Icons.map, size: 16),
                      label: const Text('Ver en mapa'),
                      style: TextButton.styleFrom(
                        foregroundColor: AppColors.primaryDark,
                        padding: EdgeInsets.zero,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
