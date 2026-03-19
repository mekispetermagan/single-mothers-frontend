import 'package:flutter/material.dart';
import "package:single_mothers/widgets.dart";
import 'package:pinput/pinput.dart';

class LoginScreen extends StatelessWidget {
  final String phone;
  final String pin;
  final bool numberIsValid;
  final bool canSubmit;
  final ValueChanged<String> onPhoneChanged;
  final ValueChanged<String> onPinChanged;
  final VoidCallback onSubmit;
  final String? message;
  final VoidCallback clearMessage;

  const LoginScreen({
    super.key,
    required this.phone,
    required this.pin,
    required this.numberIsValid,
    required this.canSubmit,
    required this.onPhoneChanged,
    required this.onPinChanged,
    required this.onSubmit,
    required this.message,
    required this.clearMessage
  });

  @override
  Widget build(BuildContext context) {
    final ColorScheme cs = Theme.of(context).colorScheme;
    if (message != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(
            SnackBar(content: Text(message!)),
          );
      });
      clearMessage();
    }

    return Scaffold(
      body: SafeArea(
        child: Align(
          alignment: Alignment.topCenter,
          child: FractionallySizedBox(
            heightFactor: 0.5,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                SizedBox(
                  width: 192,
                  child: Column(
                    children: [
                      Text(
                        "Phone number:",
                        style: TextStyle(
                          fontSize: 21,
                        ),
                      ),
                      TextField(
                        keyboardType: TextInputType.phone,
                        onChanged: onPhoneChanged,
                        style: TextStyle(
                          fontSize: 30,
                        ),
                      ),
                    ],
                  ),
                ),
                Column(
                  children: [
                    Text(
                      "Pin:",
                      style: TextStyle(
                        fontSize: 21,
                      ),
                    ),
                    SizedBox(height: 18),
                    Pinput(
                      length: 6,
                      enabled: numberIsValid,
                      onChanged: onPinChanged,
                      defaultPinTheme: PinTheme(
                        width: 56,
                        height: 64,
                        textStyle: TextStyle(
                          fontSize: 36,
                          color: cs.onSecondaryContainer,
                        ),
                        decoration: BoxDecoration(
                          color: cs.secondaryContainer,
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ],
                ),
                PrimaryActionButton(
                  text: "Submit",
                  fontSize: 24,
                  onPressed: canSubmit ? onSubmit : null,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}