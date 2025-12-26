import 'package:flutter/material.dart';
import '../../../config/theme/app_colors.dart';

class MapPage extends StatelessWidget {
  const MapPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // TODO: Integrar Google Maps aquí
          Container(
            color: AppColors.greyLight,
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.map,
                    size: 100,
                    color: AppColors.grey,
                  ),
                  SizedBox(height: 16),
                  Text(
                    'Mapa Interactivo',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Google Maps se integrará aquí',
                    style: TextStyle(
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Top bar con filtros
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: Container(
              color: Colors.white,
              padding: EdgeInsets.only(
                top: MediaQuery.of(context).padding.top + 8,
                bottom: 8,
                left: 16,
                right: 16,
              ),
              child: Row(
                children: [
                  _buildMapFilterIcon(Icons.home, true),
                  SizedBox(width: 12),
                  _buildMapFilterIcon(Icons.map_outlined, false),
                  SizedBox(width: 12),
                  _buildMapFilterIcon(Icons.local_fire_department, false),
                  SizedBox(width: 12),
                  _buildMapFilterIcon(Icons.hiking, false),
                  SizedBox(width: 12),
                  _buildMapFilterIcon(Icons.restaurant, false),
                  Spacer(),
                  IconButton(
                    icon: Icon(Icons.menu, color: AppColors.textPrimary),
                    onPressed: () {},
                  ),
                ],
              ),
            ),
          ),

          // Botón "Cómo llegar"
          Positioned(
            bottom: 100,
            left: 20,
            right: 20,
            child: ElevatedButton.icon(
              onPressed: () {
                // TODO: Cómo llegar
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryDark,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              icon: const Icon(Icons.directions),
              label: const Text(
                'Cómo llegar',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMapFilterIcon(IconData icon, bool isSelected) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: isSelected ? AppColors.primary : Colors.white,
        shape: BoxShape.circle,
        border: Border.all(
          color: isSelected ? AppColors.primary : AppColors.greyLight,
        ),
      ),
      child: Icon(
        icon,
        color: isSelected ? Colors.white : AppColors.textSecondary,
        size: 20,
      ),
    );
  }
}
