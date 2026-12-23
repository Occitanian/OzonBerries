part of 'favorites_bloc.dart';

sealed class FavoritesEvent extends Equatable {
  const FavoritesEvent();

  @override
  List<Object> get props => [];
}

class FavoritesRequested extends FavoritesEvent {
  const FavoritesRequested();
}

class FavoriteAdded extends FavoritesEvent {
  const FavoriteAdded(this.content);

  final Content content;

  @override
  List<Object> get props => [content.id];
}

class FavoriteRemoved extends FavoritesEvent {
  const FavoriteRemoved(this.contentId);

  final int contentId;

  @override
  List<Object> get props => [contentId];
}
