// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:flutter/material.dart';
// import '../models/user_model.dart';

// class AuthService extends ChangeNotifier {
//   final FirebaseAuth _auth = FirebaseAuth.instance;
//   UserModel? _currentUser;

//   UserModel? get currentUser => _currentUser;
//   bool get isLoggedIn => _currentUser != null;

//   AuthService() {
//     _auth.authStateChanges().listen((User? user) {
//       if (user == null) {
//         _currentUser = null;
//       } else {
//         _currentUser = UserModel.fromFirebaseUser(user);
//       }
//       notifyListeners(); 
//     });
//   }

//   // Registrasi Akun Baru
//   Future<String?> signUp(String email, String password) async {
//     try {
//       await _auth.createUserWithEmailAndPassword(
//         email: email,
//         password: password,
//       );
//       return null; 
//     } on FirebaseAuthException catch (e) {
//       return e.message; 
//     }
//   }

//   // Login
//   Future<String?> signIn(String email, String password) async {
//     try {
//       await _auth.signInWithEmailAndPassword(
//         email: email,
//         password: password,
//       );
//       return null; 
//     } on FirebaseAuthException catch (e) {
//       return e.message; 
//     }
//   }

//   // Logout
//   Future<void> signOut() async {
//     await _auth.signOut();
//   }

//   // Update Display Name (CRUD: Update)
//   Future<String?> updateDisplayName(String newName) async {
//     try {
//       // Pastikan nama tidak kosong
//       if (newName.isEmpty) return "Nama tampilan tidak boleh kosong.";
      
//       await _auth.currentUser?.updateDisplayName(newName);
//       await _auth.currentUser?.reload();
//       if (_auth.currentUser != null) {
//         _currentUser = UserModel.fromFirebaseUser(_auth.currentUser!);
//         notifyListeners();
//       }
//       return null;
//     } on FirebaseAuthException catch (e) {
//       return e.message;
//     }
//   }
  
//   // Delete Account (CRUD: Delete)
//   Future<String?> deleteAccount() async {
//     try {
//       // Perlu re-authentication, tetapi untuk studi kasus sederhana, kita panggil delete
//       await _auth.currentUser?.delete();
//       return null;
//     } on FirebaseAuthException catch (e) {
//       return e.message;
//     }
//   }
// }


// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:flutter/material.dart';
// import '../models/user_model.dart';
// import 'database_service.dart'; // Import DatabaseService

// class AuthService extends ChangeNotifier {
//   final FirebaseAuth _auth = FirebaseAuth.instance;
//   UserModel? _currentUser;
//   final DatabaseService _databaseService = DatabaseService(); // Inisialisasi
//   // ...

//   AuthService() {
//     _auth.authStateChanges().listen((User? user) async {
//       if (user == null) {
//         _currentUser = null;
//       } else {
//         final userModel = UserModel.fromFirebaseUser(user);
        
//         // Simpan/Update data pengguna di Firestore saat login/daftar
//         await _databaseService.saveUser(userModel);
        
//         // Ambil display name yang lebih stabil dari Firestore jika diperlukan
//         if (userModel.displayName == user.email?.split('@').first) {
//            userModel.displayName = await _databaseService.getUserDisplayName(user.uid);
//         }
        
//         _currentUser = userModel;
//       }
//       notifyListeners(); 
//     });
//   }

//   // ... (signUp, signIn, signOut tidak berubah)

//   // Update Display Name (CRUD: Update)
//   Future<String?> updateDisplayName(String newName) async {
//     try {
//       if (newName.isEmpty) return "Nama tampilan tidak boleh kosong.";
      
//       await _auth.currentUser?.updateDisplayName(newName);
//       await _auth.currentUser?.reload();
      
//       if (_auth.currentUser != null) {
//         final userModel = UserModel.fromFirebaseUser(_auth.currentUser!);
        
//         // Simpan perubahan nama ke Firestore
//         await _databaseService.saveUser(userModel); 
//         _currentUser = userModel;
        
//         notifyListeners();
//       }
//       return null;
//     } on FirebaseAuthException catch (e) {
//       return e.message;
//     }
//   }
  
//   // ... (deleteAccount tidak berubah)
// }

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import '../models/user_model.dart';

class AuthService extends ChangeNotifier {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  UserModel? _currentUser;

  UserModel? get currentUser => _currentUser;
  bool get isLoggedIn => _currentUser != null;

  AuthService() {
    _auth.authStateChanges().listen((User? user) {
      if (user == null) {
        _currentUser = null;
      } else {
        _currentUser = UserModel.fromFirebaseUser(user);
      }
      notifyListeners(); 
    });
  }

  // Registrasi Akun Baru
  Future<String?> signUp(String email, String password) async {
    try {
      await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      return null; 
    } on FirebaseAuthException catch (e) {
      return e.message; 
    }
  }

  // Login
  Future<String?> signIn(String email, String password) async {
    try {
      await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      return null; 
    } on FirebaseAuthException catch (e) {
      return e.message; 
    }
  }

  // Logout
  Future<void> signOut() async {
    await _auth.signOut();
  }

  // Update Display Name (CRUD: Update)
  Future<String?> updateDisplayName(String newName) async {
    try {
      // Pastikan nama tidak kosong
      if (newName.isEmpty) return "Nama tampilan tidak boleh kosong.";
      
      await _auth.currentUser?.updateDisplayName(newName);
      await _auth.currentUser?.reload();
      if (_auth.currentUser != null) {
        _currentUser = UserModel.fromFirebaseUser(_auth.currentUser!);
        notifyListeners();
      }
      return null;
    } on FirebaseAuthException catch (e) {
      return e.message;
    }
  }
  
  // Delete Account (CRUD: Delete)
  Future<String?> deleteAccount() async {
    try {
      // Perlu re-authentication, tetapi untuk studi kasus sederhana, kita panggil delete
      await _auth.currentUser?.delete();
      return null;
    } on FirebaseAuthException catch (e) {
      return e.message;
    }
  }
}