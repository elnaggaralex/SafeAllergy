import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

/// Represents a saved restaurant.
class SavedRestaurant {
  final String title;
  final String subtitle; // e.g. "صحي، نباتي • 4.5 كم"
  final String rating;
  final String distance;

  const SavedRestaurant({
    required this.title,
    required this.subtitle,
    required this.rating,
    required this.distance,
  });

  Map<String, dynamic> toJson() => {
        'title': title,
        'subtitle': subtitle,
        'rating': rating,
        'distance': distance,
      };

  factory SavedRestaurant.fromJson(Map<String, dynamic> json) =>
      SavedRestaurant(
        title: json['title'] as String,
        subtitle: json['subtitle'] as String,
        rating: json['rating'] as String,
        distance: json['distance'] as String,
      );
}

/// Represents a saved product (from barcode scan).
class SavedProduct {
  final String name;
  final String brand;
  final String? imageUrl;
  final String barcode;
  final List<String> tags; // e.g. ["بدون إضافات", "خالٍ من المكسرات"]

  const SavedProduct({
    required this.name,
    required this.brand,
    this.imageUrl,
    required this.barcode,
    this.tags = const [],
  });

  Map<String, dynamic> toJson() => {
        'name': name,
        'brand': brand,
        'imageUrl': imageUrl,
        'barcode': barcode,
        'tags': tags,
      };

  factory SavedProduct.fromJson(Map<String, dynamic> json) => SavedProduct(
        name: json['name'] as String,
        brand: json['brand'] as String,
        imageUrl: json['imageUrl'] as String?,
        barcode: json['barcode'] as String,
        tags: List<String>.from(json['tags'] as List? ?? []),
      );
}

class SavedService {
  static const _restaurantsKey = 'saved_restaurants';
  static const _productsKey = 'saved_products';

  // ── Restaurants ────────────────────────────────────────────────────────────

  static Future<List<SavedRestaurant>> getRestaurants() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getStringList(_restaurantsKey) ?? [];
    return raw
        .map((s) => SavedRestaurant.fromJson(jsonDecode(s) as Map<String, dynamic>))
        .toList();
  }

  static Future<bool> isRestaurantSaved(String title) async {
    final list = await getRestaurants();
    return list.any((r) => r.title == title);
  }

  static Future<void> saveRestaurant(SavedRestaurant restaurant) async {
    final prefs = await SharedPreferences.getInstance();
    final list = await getRestaurants();
    if (list.any((r) => r.title == restaurant.title)) return; // already saved
    list.add(restaurant);
    await prefs.setStringList(
        _restaurantsKey, list.map((r) => jsonEncode(r.toJson())).toList());
  }

  static Future<void> unsaveRestaurant(String title) async {
    final prefs = await SharedPreferences.getInstance();
    final list = await getRestaurants();
    list.removeWhere((r) => r.title == title);
    await prefs.setStringList(
        _restaurantsKey, list.map((r) => jsonEncode(r.toJson())).toList());
  }

  static Future<void> toggleRestaurant(SavedRestaurant restaurant) async {
    if (await isRestaurantSaved(restaurant.title)) {
      await unsaveRestaurant(restaurant.title);
    } else {
      await saveRestaurant(restaurant);
    }
  }

  // ── Products ───────────────────────────────────────────────────────────────

  static Future<List<SavedProduct>> getProducts() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getStringList(_productsKey) ?? [];
    return raw
        .map((s) => SavedProduct.fromJson(jsonDecode(s) as Map<String, dynamic>))
        .toList();
  }

  static Future<bool> isProductSaved(String barcode) async {
    final list = await getProducts();
    return list.any((p) => p.barcode == barcode);
  }

  static Future<void> saveProduct(SavedProduct product) async {
    final prefs = await SharedPreferences.getInstance();
    final list = await getProducts();
    if (list.any((p) => p.barcode == product.barcode)) return;
    list.add(product);
    await prefs.setStringList(
        _productsKey, list.map((p) => jsonEncode(p.toJson())).toList());
  }

  static Future<void> unsaveProduct(String barcode) async {
    final prefs = await SharedPreferences.getInstance();
    final list = await getProducts();
    list.removeWhere((p) => p.barcode == barcode);
    await prefs.setStringList(
        _productsKey, list.map((p) => jsonEncode(p.toJson())).toList());
  }

  static Future<void> toggleProduct(SavedProduct product) async {
    if (await isProductSaved(product.barcode)) {
      await unsaveProduct(product.barcode);
    } else {
      await saveProduct(product);
    }
  }
}
