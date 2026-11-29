import 'package:flutter/material.dart';

class CategoryIcons {
  const CategoryIcons._();

  static const Map<String, IconData> all = {
    'food': Icons.restaurant,
    'groceries': Icons.shopping_basket,
    'transport': Icons.directions_car,
    'bills': Icons.receipt_long,
    'shopping': Icons.shopping_bag,
    'health': Icons.favorite,
    'entertainment': Icons.movie,
    'family': Icons.family_restroom,
    'education': Icons.school,
    'other': Icons.category,
  };

  static IconData of(String key) => all[key] ?? Icons.category;
}
