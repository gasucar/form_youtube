import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:form_youtube/core/auth/presentation/providers/register_form_provider.dart';

import '../../../../infrastructure/commons/widgets/custom_text_form_field.dart';
import '../../../../infrastructure/helpers/validators.dart';

class RegisterFormContainer extends ConsumerWidget {
  const RegisterFormContainer({
    super.key,
    required this.formKey,
    required this.onNameChanged,
    required this.onEmailChanged,
    required this.onPasswordChanged,
    required this.onConfirmPasswordChanged,
  });

  final GlobalKey<FormState> formKey;
  final void Function(String) onNameChanged;
  final void Function(String) onEmailChanged;
  final void Function(String) onPasswordChanged;
  final void Function(String) onConfirmPasswordChanged;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(registerProvider);
    return Form(
      key: formKey,
      autovalidateMode: AutovalidateMode.onUnfocus,
      child: Column(
        children: [
          _buildField(
            label: 'Nombre',
            onChanged: onNameChanged,
            validator: RegisterValidators.name,
          ),

          _buildField(
            label: 'Email',
            keyboardType: TextInputType.emailAddress,
            onChanged: onEmailChanged,
            validator: RegisterValidators.email,
          ),

          _buildField(
            label: 'Contraseña',
            obscureText: true,
            onChanged: onPasswordChanged,
            validator: RegisterValidators.password,
          ),

          _buildField(
            label: 'Confirmar contraseña',
            obscureText: true,
            onChanged: onConfirmPasswordChanged,
            validator: (value) =>
                RegisterValidators.confirmPassword(value, state.password),
          ),
        ],
      ),
    );
  }

  Widget _buildField({
    required String label,
    required Function(String) onChanged,
    String? Function(String?)? validator,
    bool obscureText = false,
    TextInputType? keyboardType,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.8,
          ),
        ),

        const SizedBox(height: 4),

        CustomTextFormField(
          label: label,
          obscureText: obscureText,
          keyboardType: keyboardType ?? TextInputType.text,
          onChanged: onChanged,
          validator: validator,
          floatingLabelBehaviour: FloatingLabelBehavior.never,
        ),

        const SizedBox(height: 16),
      ],
    );
  }
}
