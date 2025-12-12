import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:provider/provider.dart';

import 'firebase_options.dart'; 
import 'services/auth_service.dart';
import 'views/wrapper.dart'; 

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform, 
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthService()), 
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Portal Berita',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(
            seedColor: Colors.blue.shade800, 
            secondary: Colors.redAccent,     
          ),
          useMaterial3: true,
          textTheme: const TextTheme(
            headlineLarge: TextStyle(fontWeight: FontWeight.bold, color: Colors.black87),
            headlineSmall: TextStyle(fontWeight: FontWeight.w600, color: Colors.black87),
          ),
          inputDecorationTheme: InputDecorationTheme(
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12), 
              borderSide: BorderSide.none,
            ),
            filled: true,
            fillColor: Colors.blue.shade50, 
          ),
          elevatedButtonTheme: ElevatedButtonThemeData(
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 12),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
          ),
        ),
        home: const Wrapper(), 
      ),
    );
  }
}






