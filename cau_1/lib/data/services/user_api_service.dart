import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../utils/constants.dart';

class UserApiService {

  Future<http.Response> getUsers() async {
    Uri url = Uri.parse('${AppConstants.baseUrl}/users');

    http.Response response = await http.get(
      url,
      headers: {
        'Accept': 'application/json',
      },
    );

    return response;
  }

  Future<http.Response> getUsersFromPlaceholder() async {
    Uri url = Uri.parse('https://jsonplaceholder.typicode.com/users');
    return await http.get(url);
  }
}

