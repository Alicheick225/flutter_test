import 'package:flutter/material.dart';
import '../../data/repositories/user_repository.dart';
import '../../data/models/user.dart';
import '../widgets/user_tile.dart';
import 'user_detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final UserRepository userRepository = UserRepository();
  List<User> users = [];
  bool isLoading = false;

  Future<void> loadUsers() async {
    setState(() => isLoading = true);
    try {
      users = await userRepository.fetchUsers();
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Erreur: $e")));
    }
    setState(() => isLoading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("User Manager")),
      body: Center(
        child: isLoading
            ? CircularProgressIndicator()
            : users.isEmpty
                ? ElevatedButton(
                    onPressed: loadUsers,
                    child: Text("Charger les utilisateurs"),
                  )
                : ListView.builder(
                    itemCount: users.length,
                    itemBuilder: (context, index) {
                      final user = users[index];
                      return UserTile(
                        user: user,
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => UserDetailScreen(user: user),
                          ),
                        ),
                      );
                    },
                  ),
      ),
    );
  }
}
