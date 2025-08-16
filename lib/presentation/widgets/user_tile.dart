import 'package:flutter/material.dart';
import 'package:flutter_project_test/data/models/user.dart';

class UserTile extends StatelessWidget {
  final User user;
  final VoidCallback onTap;

  const UserTile({Key? key, required this.user, required this.onTap}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(user.name),
      subtitle: Text(user.email),
      trailing: Icon(Icons.arrow_forward_ios),
      onTap: onTap,
    );
  }
}