import 'package:flutter/material.dart';
import '../../data/models/user.dart';

class UserDetailScreen extends StatelessWidget {
  final User user;
  const UserDetailScreen({Key? key, required this.user}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(user.name)),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Nom: ${user.name}", style: TextStyle(fontSize: 18)),
            SizedBox(height: 8),
            Text("Email: ${user.email}", style: TextStyle(fontSize: 16)),
            SizedBox(height: 8),
            Text("Téléphone: ${user.phone}", style: TextStyle(fontSize: 16)),
          ],
        ),
      ),
    );
  }
}
