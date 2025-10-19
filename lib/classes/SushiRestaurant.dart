import 'package:food_app/classes/MenuItem.dart';

class SushiRestaurant {
  final String name;
  final double rating;
  final int reviews;
  final String deliveryTime;
  final String image;
  final String description;
  final List<String> tags;
  final List<MenuItem> menuItems;
  SushiRestaurant({
    required this.name,
    required this.rating,
    required this.reviews,
    required this.deliveryTime,
    required this.image,
    required this.description,
    required this.tags,
    required this.menuItems,
  });
}