import 'package:flutter_easy_track/features/auth/domain/repositories/auth_repository.dart';

class LoginUseCase {
  final AuthRepository authRepository;
  LoginUseCase(this.authRepository);

  Future<String> execute(String email, String password) async {
    final userId = authRepository.login(email, password);
    return userId;
  }
}
