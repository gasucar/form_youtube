import 'package:form_youtube/core/auth/domain/entities/user.dart';
import 'package:form_youtube/core/auth/domain/repositories/auth_repository.dart';

class RegisterUserUseCase {
  final AuthRepository repository;
  RegisterUserUseCase(this.repository);

  Future<void> call(User user) {
    return repository.register(user);
  }
}
