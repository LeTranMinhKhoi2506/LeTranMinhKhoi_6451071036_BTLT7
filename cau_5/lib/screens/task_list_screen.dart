import 'package:flutter/material.dart';
import '../controller/task_controller.dart';

class TaskListScreen extends StatefulWidget {
  const TaskListScreen({super.key});

  @override
  State<TaskListScreen> createState() => _TaskListScreenState();
}

class _TaskListScreenState extends State<TaskListScreen> {
  final TaskController _controller = TaskController();

  @override
  void initState() {
    super.initState();
    _fetchTasks();
  }

  void _fetchTasks() {
    _controller.loadTasks(
      onStart: () => setState(() {}),
      onSuccess: () => setState(() {}),
      onError: (message) {
        setState(() {});
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(message)),
        );
      },
    );
  }

  Future<void> _deleteTask(int id) async {
    final success = await _controller.deleteTask(id);
    if (success) {
      setState(() {}); // Refresh UI sau khi controller xóa item trong list
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Xóa task thành công')),
        );
      }
    } else {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Xóa task thất bại')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Quản lý task (MVC)'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: _controller.isLoading
          ? const Center(child: CircularProgressIndicator())
          : _controller.tasks.isEmpty
              ? const Center(child: Text('Danh sách trống'))
              : ListView.builder(
                  itemCount: _controller.tasks.length,
                  itemBuilder: (context, index) {
                    final task = _controller.tasks[index];
                    return ListTile(
                      leading: CircleAvatar(child: Text('${index + 1}')),
                      title: Text(
                        task.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      trailing: IconButton(
                        icon: const Icon(Icons.delete_outline, color: Colors.red),
                        onPressed: () => _deleteTask(task.id),
                      ),
                    );
                  },
                ),
    );
  }
}
