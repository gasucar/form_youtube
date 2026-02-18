import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:form_youtube/core/auth/domain/entities/user.dart';
import 'package:form_youtube/core/auth/domain/usecases/register_user_use_case.dart';
import 'package:form_youtube/core/auth/presentation/providers/register_form_provider.dart';

class RegisterFormState {
  final String name;
  final String email;
  final String password;
  final String confirmPassword;
  final bool isLoading;

  const RegisterFormState({
    this.name = '',
    this.email = '',
    this.password = '',
    this.confirmPassword = '',
    this.isLoading = false,
  });

  bool get isFormValid {
    return name.isNotEmpty &&
        _isValidEmail(email) &&
        password.isNotEmpty &&
        password == confirmPassword;
  }

  bool _isValidEmail(String email) {
    final regex = RegExp(r'^[^@]+@[^@]+\.[^@]+');
    return regex.hasMatch(email);
  }

  RegisterFormState copyWith({
    String? name,
    String? email,
    String? password,
    String? confirmPassword,
    bool? isLoading,
  }) {
    return RegisterFormState(
      name: name ?? this.name,
      email: email ?? this.email,
      password: password ?? this.password,
      confirmPassword: confirmPassword ?? this.confirmPassword,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}

class RegisterFormNotifier extends Notifier<RegisterFormState> {
  late final RegisterUserUseCase _registerUser;

  @override
  RegisterFormState build() {
    _registerUser = ref.read(registerUserUseCaseProvider);
    return const RegisterFormState();
  }

  void updateName(String value) {
    state = state.copyWith(name: value);
  }

  void updateEmail(String value) {
    state = state.copyWith(email: value);
  }

  void updatePassword(String value) {
    state = state.copyWith(password: value);
  }

  void updateConfirmPassword(String value) {
    state = state.copyWith(confirmPassword: value);
  }

  void clearForm() {
    state = const RegisterFormState();
  }

  Future<void> submit() async {
    if (state.password != state.confirmPassword) return;

    state = state.copyWith(isLoading: true);

    final user = User(
      name: state.name,
      email: state.email,
      password: state.password,
    );

    await _registerUser(user);

    state = const RegisterFormState();
    state = state.copyWith(isLoading: false);
  }
}
