import 'package:form_youtube/core/auth/domain/entities/user.dart';

abstract class AuthRepository {
  Future<void> register(User user);
}
