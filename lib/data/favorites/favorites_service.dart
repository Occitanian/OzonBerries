import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../domain/models/content/content.dart';
import '../../domain/repositories/favorites/favorites_repository_interface.dart';

class FavoritesService implements FavoritesRepositoryInterface {
  FavoritesService({
    FirebaseFirestore? firestore,
    FirebaseAuth? firebaseAuth,
  }) : _firestore = firestore ?? FirebaseFirestore.instance,
       _firebaseAuth = firebaseAuth ?? FirebaseAuth.instance;

  final FirebaseFirestore _firestore;
  final FirebaseAuth _firebaseAuth;

  CollectionReference<Map<String, dynamic>> get _favorites {
    final user = _firebaseAuth.currentUser;
    if (user == null) {
      throw StateError('Войдите в аккаунт, чтобы открыть избранное.');
    }
    return _firestore
        .collection('users')
        .doc(user.uid)
        .collection('favorites');
  }

  @override
  Future<List<Content>> getFavorites() async {
    final snapshot = await _favorites.get();
    return snapshot.docs
        .map((document) => Content.fromJson(document.data()))
        .toList();
  }

  @override
  Future<void> addFavorite(Content content) async {
    await _favorites.doc(content.id.toString()).set(content.toJson());
  }

  @override
  Future<void> removeFavorite(int contentId) async {
    await _favorites.doc(contentId.toString()).delete();
  }
}
