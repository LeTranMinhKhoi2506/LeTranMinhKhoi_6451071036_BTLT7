import 'dart:convert';
import '../models/product_model.dart';
import '../services/product_api_service.dart';

class ProductRepository {
  final ProductApiService apiService;

  ProductRepository({required this.apiService});

  Future<Product> getProductDetail(int id) async {
    final response = await apiService.getProduct(id);

    if (response.statusCode == 200) {
      final Map<String, dynamic> data = json.decode(response.body);
      return Product.fromJson(data);
    } else {
      throw Exception('Failed to load product');
    }
  }
}
