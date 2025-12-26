import 'package:flutter/material.dart';
import '../../../config/theme/app_colors.dart';
import '../../widgets/common/filter_chip_widget.dart';
import '../../widgets/common/search_bar_widget.dart';

class HotelsPage extends StatefulWidget {
  const HotelsPage({super.key});

  @override
  State<HotelsPage> createState() => _HotelsPageState();
}

class _HotelsPageState extends State<HotelsPage> {
  String _selectedFilter = 'Cerca';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        title: const Text(
          'Hoteles',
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
                  hintText: 'Buscar hoteles...',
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
                      label: 'Popular',
                      isSelected: _selectedFilter == 'Popular',
                      onTap: () {
                        setState(() => _selectedFilter = 'Popular');
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Lista de hoteles
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: 3,
              itemBuilder: (context, index) => _buildHotelCard(index),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHotelCard(int index) {
    final hotels = [
      {
        'name': 'Hotel Colonial Real',
        'description': 'Hotel encantador con estilo colonial.',
        'distance': '150m',
        'time': '14min',
        'price': '\$120.000/noche',
        'rating': 4,
      },
      {
        'name': 'Hotel Mirador del Valle',
        'description': 'Velas paz méritos y posibles.',
        'distance': '250m',
        'time': '55min',
        'price': '\$140.000/noche',
        'rating': 4,
      },
      {
        'name': 'Hostal Plaza Mayor',
        'description': 'Affortable e central y acogedor.',
        'distance': '160m',
        'time': '23min',
        'price': '\$80.000',
        'rating': 4,
      },
    ];

    final hotel = hotels[index];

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
                  'https://via.placeholder.com/400x180',
                  height: 180,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      height: 180,
                      color: AppColors.greyLight,
                      child: const Icon(
                        Icons.hotel,
                        size: 50,
                        color: AppColors.grey,
                      ),
                    );
                  },
                ),
                // Estrellas en la esquina
                Positioned(
                  top: 12,
                  right: 12,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.6),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Row(
                      children: List.generate(5, (i) {
                        return Icon(
                          i < (hotel['rating'] as int)
                              ? Icons.star
                              : Icons.star_border,
                          color: Colors.amber,
                          size: 14,
                        );
                      }),
                    ),
                  ),
                ),
              ],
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
                        hotel['name'] as String,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: AppColors.textPrimary,
                        ),
                      ),
                    ),
                    Text(
                      hotel['price'] as String,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: AppColors.primary,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  hotel['description'] as String,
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
                      hotel['distance'] as String,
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
                      hotel['time'] as String,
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
                        foregroundColor: AppColors.primary,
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
