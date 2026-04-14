import 'package:flutter/material.dart';
import '../screens/product_detail_screen.dart';

class Routes {
  static const String productDetail = '/product_detail';

  static Map<String, WidgetBuilder> routes = {
    productDetail: (context) => const ProductDetailScreen(productId: 1), // Mặc định ID = 1 cho demo
  };
}
