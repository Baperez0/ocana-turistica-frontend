import 'package:equatable/equatable.dart';
import 'category.dart';

class TouristSpot extends Equatable {
  final int id;
  final String name;
  final String? description;
  final double latitude;
  final double longitude;
  final String? address;
  final String? city;
  final String? department;
  final String country;
  final Category? category;
  final List<String> images;
  final double averageRating;
  final int reviewCount;
  final String? phone;
  final String? email;
  final String? website;
  final List<String> openingHours;
  final bool isVerified;
  final DateTime createdAt;

  const TouristSpot({
    required this.id,
    required this.name,
    this.description,
    required this.latitude,
    required this.longitude,
    this.address,
    this.city,
    this.department,
    required this.country,
    this.category,
    required this.images,
    required this.averageRating,
    required this.reviewCount,
    this.phone,
    this.email,
    this.website,
    required this.openingHours,
    required this.isVerified,
    required this.createdAt,
  });

  @override
  List<Object?> get props => [
        id,
        name,
        description,
        latitude,
        longitude,
        address,
        city,
        department,
        country,
        category,
        images,
        averageRating,
        reviewCount,
        phone,
        email,
        website,
        openingHours,
        isVerified,
        createdAt,
      ];
}
