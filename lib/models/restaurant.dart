import 'menu_item.dart';

class Restaurant {
  final String id;
  final String name;
  final String imageUrl; // Cover photo
  final double rating;   // e.g., 4.5
  final String deliveryTime; // e.g., "30-45 min"
  final double deliveryFee;
  final List<String> tags; // e.g., ["Italian", "Pizza", "Comfort Food"]
  final List<MenuItem> menu; // The actual food list

  Restaurant({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.rating,
    required this.deliveryTime,
    required this.deliveryFee,
    required this.tags,
    required this.menu,
  });
}