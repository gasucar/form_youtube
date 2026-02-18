import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:form_youtube/core/auth/presentation/providers/register_form_provider.dart';
import 'package:form_youtube/core/auth/presentation/widgets/register_form_buttons.dart';
import 'package:form_youtube/core/auth/presentation/widgets/register_form_container.dart';

class RegisterPage extends ConsumerWidget {
  RegisterPage({super.key});
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(registerProvider);
    final notifier = ref.read(registerProvider.notifier);

    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          child: Container(
            width: 450,
            padding: const EdgeInsets.all(32),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  'Registrate aqui',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.amberAccent,
                  ),
                ),

                const SizedBox(height: 24),

                RegisterFormContainer(
                  formKey: _formKey,
                  onNameChanged: notifier.updateName,
                  onEmailChanged: notifier.updateEmail,
                  onPasswordChanged: notifier.updatePassword,
                  onConfirmPasswordChanged: notifier.updateConfirmPassword,
                ),

                const SizedBox(height: 24),

                RegisterFormButtons(
                  isLoading: state.isLoading,
                  isDisabled: state.isLoading || !state.isFormValid,
                  onClear: () {
                    _formKey.currentState?.reset();
                    notifier.clearForm();
                  },
                  onSubmit: () async {
                    await notifier.submit();

                    if (!context.mounted) return;

                    if (!state.isFormValid) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(
                            'Por favor, completa el formulario correctamente.',
                          ),
                        ),
                      );
                      return;
                    }

                    showDialog(
                      context: context,
                      builder: (_) => AlertDialog(
                        title: const Text("Registro exitoso"),
                        content: const Text(
                          "¡Te has registrado correctamente!",
                        ),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(context),
                            child: const Text("Ok"),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
