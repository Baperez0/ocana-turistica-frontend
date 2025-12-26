import 'package:equatable/equatable.dart';

class Category extends Equatable {
  final int id;
  final String name;
  final String? description;
  final String? iconUrl;

  const Category({
    required this.id,
    required this.name,
    this.description,
    this.iconUrl,
  });

  @override
  List<Object?> get props => [id, name, description, iconUrl];
}
