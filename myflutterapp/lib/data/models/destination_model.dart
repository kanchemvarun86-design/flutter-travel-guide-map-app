import 'package:equatable/equatable.dart';

class Destination extends Equatable {
  final String id;
  final String name;
  final String description;
  final String imageUrl;
  final String location;
  final double latitude;
  final double longitude;
  final List<String> categories;
  final double rating;
  final int reviewCount;
  final List<String> tips;
  final List<String> images;
  final Map<String, dynamic> details;
  final bool isFeatured;
  final double price;
  final String bestTimeToVisit;

  const Destination({
    required this.id,
    required this.name,
    required this.description,
    required this.imageUrl,
    required this.location,
    required this.latitude,
    required this.longitude,
    required this.categories,
    required this.rating,
    required this.reviewCount,
    required this.tips,
    required this.images,
    required this.details,
    this.isFeatured = false,
    this.price = 0,
    this.bestTimeToVisit = '',
  });

  factory Destination.fromJson(Map<String, dynamic> json) {
    return Destination(
      id: json['id'],
      name: json['name'],
      description: json['description'],
      imageUrl: json['imageUrl'],
      location: json['location'],
      latitude: json['latitude'],
      longitude: json['longitude'],
      categories: List<String>.from(json['categories']),
      rating: json['rating']?.toDouble() ?? 0.0,
      reviewCount: json['reviewCount'] ?? 0,
      tips: List<String>.from(json['tips'] ?? []),
      images: List<String>.from(json['images'] ?? []),
      details: json['details'] ?? {},
      isFeatured: json['isFeatured'] ?? false,
      price: json['price']?.toDouble() ?? 0.0,
      bestTimeToVisit: json['bestTimeToVisit'] ?? '',
    );
  }

  @override
  List<Object?> get props => [
        id,
        name,
        description,
        imageUrl,
        location,
        latitude,
        longitude,
        categories,
        rating,
        reviewCount,
        tips,
        images,
        details,
        isFeatured,
        price,
        bestTimeToVisit,
      ];
}