import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:hive/hive.dart';
import '../models/product_model.dart';

class ProductRepository {
  final Box<Product> _box = Hive.box<Product>('productsBox');


  Future<List<Product>> fetchProducts({int limit = 10, int skip = 0}) async {
    final url = Uri.parse('https://dummyjson.com/products?limit=$limit&skip=$skip');
    final response = await http.get(url);
    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final products = (data['products'] as List)
          .map((json) => Product.fromJson(json))
          .toList();


      for (var product in products) {
        if (!_box.values.any((p) => p.id == product.id)) {
          await _box.add(product);
        }
      }

      return products;
    } else {
      throw Exception('Failed to load products');
    }
  }


  Stream<List<Product>> watchProducts() async* {
    yield _box.values.toList();
    await for (var _ in _box.watch()) {
      yield _box.values.toList();
    }
  }
}
