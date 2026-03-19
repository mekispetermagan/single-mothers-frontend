import 'package:flutter/material.dart';
import 'package:single_mothers/models/registration_data.dart';
import 'package:single_mothers/widgets/buttons.dart';

class RegistrationScreen extends StatelessWidget {
  final RegistrationData data;
  final ValueChanged<String> onFirstNameChanged;
  final ValueChanged<String> onFurtherNamesChanged;
  final ValueChanged<String> onAgeChanged;
  final ValueChanged<String> onLocationChanged;
  final ValueChanged<String> onPhoneChanged;
  final ValueChanged<String> onPinChanged;
  final VoidCallback onSubmit;
  final String? message;
  final VoidCallback clearMessage;

  const RegistrationScreen({
    required this.data,
    required this.onFirstNameChanged,
    required this.onFurtherNamesChanged,
    required this.onAgeChanged,
    required this.onLocationChanged,
    required this.onPhoneChanged,
    required this.onPinChanged,
    required this.onSubmit,
    required this.message,
    required this.clearMessage,
    super.key,
  });

  @override
  Widget build(BuildContext context) {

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
      appBar: AppBar(title: Text("Register", style: TextStyle(fontSize: 30))),
      body: SafeArea(
        child: SizedBox.expand(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        TextFormField(
                          initialValue: data.firstName,
                          onChanged: onFirstNameChanged,
                          textInputAction: TextInputAction.next,
                          style: TextStyle(fontSize: 21),
                          decoration: InputDecoration(
                            labelText: 'First name',
                            errorText: data.firstNameError,
                          ),
                        ),
                        const SizedBox(height: 12),
                        TextFormField(
                          initialValue: data.furtherNames,
                          onChanged: onFurtherNamesChanged,
                          textInputAction: TextInputAction.next,
                          style: TextStyle(fontSize: 21),
                          decoration: InputDecoration(
                            labelText: 'Further names',
                            errorText: data.furtherNamesError,
                          ),
                        ),
                        const SizedBox(height: 12),
                        TextFormField(
                          initialValue: data.age,
                          onChanged: onAgeChanged,
                          keyboardType: TextInputType.number,
                          textInputAction: TextInputAction.next,
                          style: TextStyle(fontSize: 21),
                          decoration: InputDecoration(
                            labelText: 'Age',
                            errorText: data.ageError,
                          ),
                        ),
                        const SizedBox(height: 12),
                        TextFormField(
                          initialValue: data.location,
                          onChanged: onLocationChanged,
                          textInputAction: TextInputAction.next,
                          style: TextStyle(fontSize: 21),
                          decoration: InputDecoration(
                            labelText: 'Location',
                            errorText: data.locationError,
                          ),
                        ),
                        const SizedBox(height: 12),
                        TextFormField(
                          initialValue: data.phone,
                          onChanged: onPhoneChanged,
                          keyboardType: TextInputType.phone,
                          textInputAction: TextInputAction.next,
                          style: TextStyle(fontSize: 21),
                          decoration: InputDecoration(
                            labelText: 'Phone number',
                            errorText: data.phoneError,
                          ),
                        ),
                        const SizedBox(height: 12),
                        TextFormField(
                          initialValue: data.pin,
                          onChanged: onPinChanged,
                          keyboardType: TextInputType.number,
                          obscureText: true,
                          textInputAction: TextInputAction.done,
                          style: TextStyle(fontSize: 21),
                          decoration: InputDecoration(
                            labelText: 'Pin',
                            errorText: data.pinError,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Align(
                  alignment: Alignment.centerRight,
                  child: PrimaryActionButton(
                    onPressed: data.isSubmitEnabled ? onSubmit : null,
                    text: "Join the community",
                    fontSize: 24,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}