import 'package:firebase_auth/firebase_auth.dart';

class UserModel {
  final String uid;
  final String? email;
  String? displayName; // Dibuat non-final agar bisa diubah setelah fetch dari Firestore

  UserModel({required this.uid, this.email, this.displayName});

  factory UserModel.fromFirebaseUser(User user) {
    return UserModel(
      uid: user.uid,
      email: user.email,
      displayName: user.displayName ?? user.email?.split('@').first,
    );
  }
}

// import 'package:firebase_auth/firebase_auth.dart';

// class UserModel {
//   final String uid;
//   final String? email;
//   final String? displayName;

//   UserModel({required this.uid, this.email, this.displayName});

//   factory UserModel.fromFirebaseUser(User user) {
//     return UserModel(
//       uid: user.uid,
//       email: user.email,
//       displayName: user.displayName ?? user.email?.split('@').first,
//     );
//   }
// }