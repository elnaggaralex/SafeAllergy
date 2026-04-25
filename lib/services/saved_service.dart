import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

/// Represents a saved store.
class SavedStore {
  final String title;
  final String description; // e.g. "نحن نقدم تجربة طعام إيطالية أصيلة..."
  final String rating;
  final String distance;

  const SavedStore({
    required this.title,
    required this.description,
    required this.rating,
    required this.distance,
  });

  Map<String, dynamic> toJson() => {
        'title': title,
        'description': description,
        'rating': rating,
        'distance': distance,
      };

  factory SavedStore.fromJson(Map<String, dynamic> json) =>
      SavedStore(
        title: json['title'] as String,
        description: (json['description'] ?? json['subtitle'] ?? '') as String,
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
  static const _storesKey = 'saved_stores';
  static const _productsKey = 'saved_products';

  // ── Stores ────────────────────────────────────────────────────────────

  static Future<List<SavedStore>> getStores() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getStringList(_storesKey) ?? [];
    return raw
        .map((s) => SavedStore.fromJson(jsonDecode(s) as Map<String, dynamic>))
        .toList();
  }

  static Future<bool> isStoreSaved(String title) async {
    final list = await getStores();
    return list.any((r) => r.title == title);
  }

  static Future<void> saveStore(SavedStore store) async {
    final prefs = await SharedPreferences.getInstance();
    final list = await getStores();
    if (list.any((r) => r.title == store.title)) return; // already saved
    list.add(store);
    await prefs.setStringList(
        _storesKey, list.map((r) => jsonEncode(r.toJson())).toList());
  }

  static Future<void> unsaveStore(String title) async {
    final prefs = await SharedPreferences.getInstance();
    final list = await getStores();
    list.removeWhere((r) => r.title == title);
    await prefs.setStringList(
        _storesKey, list.map((r) => jsonEncode(r.toJson())).toList());
  }

  static Future<void> toggleStore(SavedStore store) async {
    if (await isStoreSaved(store.title)) {
      await unsaveStore(store.title);
    } else {
      await saveStore(store);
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
