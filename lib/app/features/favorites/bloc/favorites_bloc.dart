import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../domain/models/content/content.dart';
import '../../../../domain/repositories/favorites/favorites_repository_interface.dart';

part 'favorites_event.dart';
part 'favorites_state.dart';

class FavoritesBloc extends Bloc<FavoritesEvent, FavoritesState> {
  FavoritesBloc(this._repository) : super(const FavoritesInitial()) {
    on<FavoritesRequested>(_onRequested);
    on<FavoriteAdded>(_onAdded);
    on<FavoriteRemoved>(_onRemoved);
  }

  final FavoritesRepositoryInterface _repository;

  Future<void> _onRequested(
    FavoritesRequested event,
    Emitter<FavoritesState> emit,
  ) async {
    emit(const FavoritesLoading());
    try {
      emit(FavoritesLoaded(await _repository.getFavorites()));
    } catch (error) {
      emit(FavoritesFailure(error.toString()));
    }
  }

  Future<void> _onAdded(
    FavoriteAdded event,
    Emitter<FavoritesState> emit,
  ) async {
    try {
      await _repository.addFavorite(event.content);
      emit(FavoritesLoaded(await _repository.getFavorites()));
    } catch (error) {
      emit(FavoritesFailure(error.toString()));
    }
  }

  Future<void> _onRemoved(
    FavoriteRemoved event,
    Emitter<FavoritesState> emit,
  ) async {
    try {
      await _repository.removeFavorite(event.contentId);
      emit(FavoritesLoaded(await _repository.getFavorites()));
    } catch (error) {
      emit(FavoritesFailure(error.toString()));
    }
  }
}
