import '../data/models/task_model.dart';
import '../data/services/task_service.dart';

class TaskController {
  final TaskService _service = TaskService();
  List<Task> tasks = [];
  bool isLoading = false;

  Future<void> loadTasks({
    required Function() onStart,
    required Function() onSuccess,
    required Function(String) onError,
  }) async {
    isLoading = true;
    onStart();
    try {
      tasks = await _service.fetchTasks();
      isLoading = false;
      onSuccess();
    } catch (e) {
      isLoading = false;
      onError(e.toString());
    }
  }

  Future<bool> deleteTask(int id) async {
    final success = await _service.deleteTask(id);
    if (success) {
      tasks.removeWhere((task) => task.id == id);
    }
    return success;
  }
}
