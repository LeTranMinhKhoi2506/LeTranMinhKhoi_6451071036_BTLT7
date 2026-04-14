import 'package:flutter/material.dart';
import '../screens/user_list_screen.dart';

class Routes {
  static const String userList = '/user_list';

  static Map<String, WidgetBuilder> routes = {
    userList: (context) => const UserListScreen(),
  };
}
