import 'package:http/http.dart' as http;

class ProductApiService {
  Future<http.Response> getProduct(int id) async {
    final url = Uri.parse('https://fakestoreapi.com/products/$id');
    return await http.get(url);
  }
}
