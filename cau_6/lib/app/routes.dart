import 'package:flutter/material.dart';
import '../screens/search_product_screen.dart';

class Routes {
  static const String searchProduct = '/';

  static Map<String, WidgetBuilder> routes = {
    searchProduct: (context) => const SearchProductScreen(),
  };
}
