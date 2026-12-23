abstract interface class AuthRepositoryInterface {
  Future<void> signUp({
    required String email,
    required String password,
  });

  Future<void> logIn({
    required String email,
    required String password,
  });

  Future<void> logOut();
}
