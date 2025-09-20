import 'package:app_demo/models/products.dart';
import 'package:app_demo/services/api_service.dart';
import 'package:app_demo/services/demo_service.dart';

class ProductRepository {
  final DemoService _apiService = DemoService();

  Future<List<Product>> getProducts() async {
    try {
      final response = await _apiService.get('/products?limit=10&skip=0&select=title,price,category,thumbnail,description,rating,brand,sku');

      if (response.statusCode == 200) {
        final List<dynamic> data = response.data['products'];
        return data.map((json) => Product.fromJson(json)).toList();
      } else {
        throw Exception('Error al obtener Productos');
      }
    } catch (e) {
      throw Exception('Error** $e');
    }
  }

  Future<Product> createProduct(Product product) async {
    try {
      final response = await _apiService.post(
        '/users',
        data: product.toJson(),
      );
      
      if (response.statusCode == 201) {
        return Product.fromJson(response.data);
      } else {
        throw Exception('Error al crear el usuario');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  Future<Product> getProductById(String id) async {
    try {
      final response = await _apiService.get('products/$id');

      if (response.statusCode == 200) {
        return Product.fromJson(response.data);
      } else {
        throw Exception('Error al obtener el Producto');
      }
    } catch (e) {
      throw Exception('Error 1. $e');
    }
  }
}
