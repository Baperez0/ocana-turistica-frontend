import '../../domain/entities/category.dart';
import '../../domain/entities/tourist_spot.dart';
import 'category_model.dart';

class TouristSpotModel extends TouristSpot {
  const TouristSpotModel({
    required super.id,
    required super.name,
    super.description,
    required super.latitude,
    required super.longitude,
    super.address,
    super.city,
    super.department,
    required super.country,
    super.category,
    required super.images,
    required super.averageRating,
    required super.reviewCount,
    super.phone,
    super.email,
    super.website,
    required super.openingHours,
    required super.isVerified,
    required super.createdAt,
  });

  factory TouristSpotModel.fromJson(Map<String, dynamic> json) {
    return TouristSpotModel(
      id: json['id'] as int,
      name: json['name'] as String,
      description: json['description'] as String?,
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
      address: json['address'] as String?,
      city: json['city'] as String?,
      department: json['department'] as String?,
      country: json['country'] as String? ?? 'Colombia',
      category: json['category'] != null
          ? CategoryModel.fromJson(json['category'] as Map<String, dynamic>)
          : null,
      images: (json['images'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          [],
      averageRating: (json['averageRating'] as num?)?.toDouble() ?? 0.0,
      reviewCount: json['reviewCount'] as int? ?? 0,
      phone: json['phone'] as String?,
      email: json['email'] as String?,
      website: json['website'] as String?,
      openingHours: (json['openingHours'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          [],
      isVerified: json['isVerified'] as bool? ?? false,
      createdAt: DateTime.parse(json['createdAt'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'latitude': latitude,
      'longitude': longitude,
      'address': address,
      'city': city,
      'department': department,
      'country': country,
      'category': category != null
          ? (category as CategoryModel).toJson()
          : null,
      'images': images,
      'averageRating': averageRating,
      'reviewCount': reviewCount,
      'phone': phone,
      'email': email,
      'website': website,
      'openingHours': openingHours,
      'isVerified': isVerified,
      'createdAt': createdAt.toIso8601String(),
    };
  }
}
