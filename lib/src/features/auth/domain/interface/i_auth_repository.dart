abstract class IAuthRepository {
  Future<bool> signUp({required String email, required String password, required DateTime dob, required String name});
  Future<void> signin({required String email, required String password});
}
