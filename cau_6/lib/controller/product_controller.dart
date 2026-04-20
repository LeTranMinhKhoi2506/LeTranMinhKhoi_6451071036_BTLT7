import 'package:flutter/material.dart';
import '../data/models/product_model.dart';
import '../data/services/product_service.dart';

class ProductController extends ChangeNotifier {
  final ProductService _service = ProductService();
  
  List<Product> _products = [];
  List<Product> get products => _products;
  
  bool _isLoading = false;
  bool get isLoading => _isLoading;

  Future<void> searchProducts(String query) async {
    _isLoading = true;
    notifyListeners();
    
    try {
      _products = await _service.searchProducts(query);
    } catch (e) {
      _products = [];
      // Handle error if needed
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
