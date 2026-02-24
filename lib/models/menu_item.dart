import './menu_option.dart';

class MenuItem {
  final String id;
  final String name;
  final String description;
  final List<MenuOption> options;
  final double price;
  final String imageUrl;
  final String category; 

  MenuItem({
    required this.id,
    required this.name,
    required this.description,
    required this.options,
    required this.price,
    required this.imageUrl,
    required this.category,
  });
}