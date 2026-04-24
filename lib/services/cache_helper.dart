import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/product_model.dart';

class CacheHelper {
  static late SharedPreferences prefs;

  static Future<void> init() async {
    prefs = await SharedPreferences.getInstance();
  }

  static Future<void> cacheProducts(List<ProductModel> products) async {
    List<String> productsJson = products.map((p) => jsonEncode(p.toJson())).toList();
    await prefs.setStringList('cached_products', productsJson);
  }

  static List<ProductModel> getCachedProducts() {
    List<String>? cachedList = prefs.getStringList('cached_products');
    if (cachedList != null) {
      return cachedList
          .map((item) => ProductModel.fromJson(jsonDecode(item)))
          .toList();
    }
    return [];
  }
}