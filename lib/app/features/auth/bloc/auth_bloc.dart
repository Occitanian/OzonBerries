import 'package:equatable/equatable.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../domain/repositories/auth/auth_repository_interface.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc(this._repository) : super(const AuthInitial()) {
    on<AuthSignUpRequested>(_onSignUp);
    on<AuthLogInRequested>(_onLogIn);
    on<AuthLogOutRequested>(_onLogOut);
  }

  final AuthRepositoryInterface _repository;

  Future<void> _onSignUp(
    AuthSignUpRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthInProgress());
    try {
      await _repository.signUp(email: event.email, password: event.password);
      emit(const Authenticated());
    } on FirebaseAuthException catch (error) {
      emit(AuthFailure(_authErrorMessage(error)));
    } catch (error) {
      emit(AuthFailure(error.toString()));
    }
  }

  Future<void> _onLogIn(
    AuthLogInRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthInProgress());
    try {
      await _repository.logIn(email: event.email, password: event.password);
      emit(const Authenticated());
    } on FirebaseAuthException catch (error) {
      emit(AuthFailure(_authErrorMessage(error)));
    } catch (error) {
      emit(AuthFailure(error.toString()));
    }
  }

  Future<void> _onLogOut(
    AuthLogOutRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthInProgress());
    try {
      await _repository.logOut();
      emit(const AuthSignedOut());
    } on FirebaseAuthException catch (error) {
      emit(AuthFailure(_authErrorMessage(error)));
    } catch (error) {
      emit(AuthFailure(error.toString()));
    }
  }

  String _authErrorMessage(FirebaseAuthException error) {
    return switch (error.code) {
      'email-already-in-use' => 'Аккаунт с таким адресом уже существует.',
      'invalid-email' => 'Некорректный адрес электронной почты.',
      'weak-password' => 'Пароль слишком простой.',
      'user-not-found' || 'wrong-password' || 'invalid-credential' =>
        'Неверный адрес или пароль.',
      'too-many-requests' => 'Слишком много попыток. Попробуйте позже.',
      _ => error.message ?? 'Ошибка Firebase Authentication: ${error.code}',
    };
  }
}
