import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../utils/constants.dart';
import '../models/task_model.dart';

class TaskService {
  final String _endpoint = '${AppConstants.baseUrl}/todos';

  Future<List<Task>> fetchTasks() async {
    final response = await http.get(Uri.parse('$_endpoint?_limit=10'));
    if (response.statusCode == 200) {
      List jsonResponse = json.decode(response.body);
      return jsonResponse.map((task) => Task.fromJson(task)).toList();
    } else {
      throw Exception('Failed to load tasks');
    }
  }

  Future<bool> deleteTask(int id) async {
    final response = await http.delete(Uri.parse('$_endpoint/$id'));
    return response.statusCode == 200;
  }
}
