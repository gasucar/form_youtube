import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:form_youtube/core/auth/domain/usecases/register_user_use_case.dart';
import 'package:form_youtube/core/auth/infrastructure/auth_repository_impl.dart';
import 'package:form_youtube/core/auth/presentation/providers/register_form_notifier.dart';

final registerUserUseCaseProvider = Provider<RegisterUserUseCase>((ref) {
  return RegisterUserUseCase(AuthRepositoryImpl());
});

final registerProvider =
    NotifierProvider<RegisterFormNotifier, RegisterFormState>(
      RegisterFormNotifier.new,
    );
