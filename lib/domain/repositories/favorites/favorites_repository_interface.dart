import '../../models/content/content.dart';

abstract interface class FavoritesRepositoryInterface {
  Future<List<Content>> getFavorites();

  Future<void> addFavorite(Content content);

  Future<void> removeFavorite(int contentId);
}
