import 'package:flutter_easy_track/features/auth/data/datasources/auth_data_source.dart';
import 'package:flutter_easy_track/features/auth/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl extends AuthRepository {
  final AuthDataSource authDataSource;
  AuthRepositoryImpl(this.authDataSource);
  @override
  Future<String> login(String email, String password) async {
    final String userId = await authDataSource.login(email, password);
    return userId;
  }

  @override
  Future<void> logout() {
    throw UnimplementedError();
  }
}
