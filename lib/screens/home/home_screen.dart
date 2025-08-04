import 'package:flutter/material.dart';
import '../auth/auth_service.dart';
import '../auth/signin_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  void logout(BuildContext context) async {
    await AuthService().signOut();
    Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const SignInScreen()));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Dashboard"),
        actions: [
          IconButton(
            onPressed: () => logout(context),
            icon: const Icon(Icons.logout),
          )
        ],
      ),
      body: const Center(
        child: Text(" You're Logged In congraulations", style: TextStyle(fontSize: 24)),
      ),
    );
  }
}
