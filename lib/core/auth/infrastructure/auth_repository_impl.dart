import 'package:form_youtube/core/auth/domain/entities/user.dart';
import 'package:form_youtube/core/auth/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  @override
  Future<void> register(User user) async {
    await Future.delayed(const Duration(seconds: 1));
  }
}
