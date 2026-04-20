import 'package:flutter/material.dart';
import '../data/models/user_model.dart';
import '../controller/user_controller.dart';

class UpdateUserScreen extends StatefulWidget {
  const UpdateUserScreen({super.key});

  @override
  State<UpdateUserScreen> createState() => _UpdateUserScreenState();
}

class _UpdateUserScreenState extends State<UpdateUserScreen> {
  final _formKey = GlobalKey<FormState>();
  final UserController _controller = UserController();
  
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadUserData();
    
    _controller.addListener(_onControllerUpdate);
  }

  void _onControllerUpdate() {
    if (_controller.user != null && _nameController.text.isEmpty) {
      _nameController.text = _controller.user!.name;
      _emailController.text = _controller.user!.email;
      _phoneController.text = _controller.user!.phone;
    }
  }

  Future<void> _loadUserData() async {
    // Giả sử update user có id là 1
    await _controller.fetchUser(1);
  }

  @override
  void dispose() {
    _controller.removeListener(_onControllerUpdate);
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  void _submitForm() async {
    if (_formKey.currentState!.validate()) {
      final updatedUser = _controller.user!.copyWith(
        name: _nameController.text,
        email: _emailController.text,
        phone: _phoneController.text,
      );

      final success = await _controller.updateUser(updatedUser);
      
      if (mounted) {
        if (success) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Cập nhật thông tin thành công!')),
          );
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Lỗi: ${_controller.errorMessage}')),
          );
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Hồ sơ cá nhân'),
      ),
      body: ListenableBuilder(
        listenable: _controller,
        builder: (context, child) {
          if (_controller.isLoading && _controller.user == null) {
            return const Center(child: CircularProgressIndicator());
          }

          if (_controller.errorMessage != null && _controller.user == null) {
            return Center(child: Text(_controller.errorMessage!));
          }

          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: Form(
              key: _formKey,
              child: ListView(
                children: [
                  TextFormField(
                    controller: _nameController,
                    decoration: const InputDecoration(labelText: 'Họ và tên'),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Vui lòng nhập tên';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _emailController,
                    decoration: const InputDecoration(labelText: 'Email'),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Vui lòng nhập email';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _phoneController,
                    decoration: const InputDecoration(labelText: 'Số điện thoại'),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Vui lòng nhập số điện thoại';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 32),
                  ElevatedButton(
                    onPressed: _controller.isLoading ? null : _submitForm,
                    child: _controller.isLoading 
                      ? const CircularProgressIndicator()
                      : const Text('Cập nhật'),
                  ),
                  if (_controller.user != null) ...[
                    const SizedBox(height: 32),
                    const Text('Dữ liệu hiện tại:', style: TextStyle(fontWeight: FontWeight.bold)),
                    Text('Tên: ${_controller.user!.name}'),
                    Text('Email: ${_controller.user!.email}'),
                    Text('SĐT: ${_controller.user!.phone}'),
                  ]
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
