import 'restaurant.dart';
import 'menu_item.dart';

class User {
  final String id;
  final String name;
  final String email;
  final String profileImage;
  final List<Restaurant> favoriteRestaurants; // List of favorites
  final List<MenuItem> cart; // Items currently in cart

  User({
    required this.id,
    required this.name,
    required this.email,
    required this.profileImage,
    this.favoriteRestaurants = const [], // Default to empty
    this.cart = const [],
  });
}