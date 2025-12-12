import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/auth_service.dart';
import 'auth/auth_screen.dart'; 
import 'home_screen.dart';      

class Wrapper extends StatelessWidget {
  const Wrapper({super.key});

  @override
  Widget build(BuildContext context) {
    final authService = Provider.of<AuthService>(context);

    // Jika sudah login, berikan akses ke fitur utama (HomeScreen)
    if (authService.isLoggedIn) {
      return const HomeScreen(); 
    } 
    // Jika belum login, hanya berikan akses ke AuthScreen
    else {
      return const AuthScreen(); 
    }
  }
}