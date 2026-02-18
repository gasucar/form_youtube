import 'package:flutter/material.dart';

class RegisterFormButtons extends StatelessWidget {
  final bool isLoading;
  final bool isDisabled;
  final VoidCallback onSubmit;
  final VoidCallback onClear;

  const RegisterFormButtons({
    super.key,
    required this.isLoading,
    required this.isDisabled,
    required this.onSubmit,
    required this.onClear,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        SizedBox(
          height: 48,
          width: 180,
          child: ElevatedButton(
            onPressed: isDisabled ? null : onSubmit,
            style: ButtonStyle(
              backgroundColor: WidgetStateProperty.resolveWith((states) {
                if (states.contains(WidgetState.disabled)) {
                  return const Color.fromARGB(
                    255,
                    27,
                    25,
                    25,
                  ).withValues(alpha: 0.2);
                }
                return const Color.fromARGB(255, 27, 25, 25);
              }),
              foregroundColor: WidgetStateProperty.resolveWith((states) {
                if (states.contains(WidgetState.disabled)) {
                  return Colors.white10;
                }
                return Colors.white;
              }),
              side: WidgetStateProperty.all(
                const BorderSide(color: Colors.amber, width: 2),
              ),
              shape: WidgetStateProperty.all(
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),

            child: isLoading
                ? const SizedBox(
                    height: 20,
                    width: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: Colors.amber,
                    ),
                  )
                : Text(
                    'Registrarse',
                    style: TextStyle(
                      fontWeight: isDisabled
                          ? FontWeight.w400
                          : FontWeight.w600,
                      fontSize: 15,
                      letterSpacing: 0.3,
                    ),
                  ),
          ),
        ),

        const SizedBox(width: 12),

        SizedBox(
          height: 48,
          width: 180,
          child: OutlinedButton(
            onPressed: isLoading ? null : onClear,
            style: ButtonStyle(
              side: WidgetStateProperty.all(
                const BorderSide(color: Colors.amber, width: 1.5),
              ),

              shape: WidgetStateProperty.all(
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),

              foregroundColor: WidgetStateProperty.all(Colors.white),
            ),
            child: const Text(
              'Limpiar',
              style: TextStyle(fontWeight: FontWeight.w500, fontSize: 15),
            ),
          ),
        ),
      ],
    );
  }
}
