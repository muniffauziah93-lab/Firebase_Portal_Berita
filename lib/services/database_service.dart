import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/user_model.dart';
import '../models/comment_model.dart';

class DatabaseService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // 1. Simpan/Update Data Pengguna di Firestore
  Future<void> saveUser(UserModel user) async {
    final userRef = _db.collection('users').doc(user.uid);
    
    final data = {
      'email': user.email,
      'displayName': user.displayName,
      'uid': user.uid,
      'lastLogin': FieldValue.serverTimestamp(), 
    };

    await userRef.set(data, SetOptions(merge: true));
  }

  // 2. Mendapatkan Nama Pengguna dari Firestore (Opsional: jika Auth displayName null)
  Future<String?> getUserDisplayName(String uid) async {
    final docSnapshot = await _db.collection('users').doc(uid).get();
    
    if (docSnapshot.exists) {
      return docSnapshot.data()?['displayName'] as String?;
    }
    return null;
  }

  // 3. Tambahkan Komentar
  Future<void> addComment(CommentModel comment) async {
    // Kami menggunakan koleksi 'news' dan sub-koleksi 'comments'
    final commentsCollection = _db
        .collection('news') // Koleksi untuk menyimpan berita
        .doc(comment.newsId)
        .collection('comments');
        
    await commentsCollection.add(comment.toFirestore());
  }

  // 4. Dapatkan Stream Komentar
  Stream<List<CommentModel>> streamComments(String newsId) {
    return _db
        .collection('news')
        .doc(newsId)
        .collection('comments')
        .orderBy('timestamp', descending: true)
        .snapshots()
        .map((snapshot) {
          return snapshot.docs.map((doc) => CommentModel.fromFirestore(doc.data(), doc.id)).toList();
        });
  }
}