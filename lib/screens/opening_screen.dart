import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import '../widgets.dart';

class OpeningScreen extends StatelessWidget {
  final VoidCallback loginCallback;
  final VoidCallback registerCallback;
  const OpeningScreen({
    required this.loginCallback,
    required this.registerCallback,
    super.key
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SizedBox.expand(

          child: Padding(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const Text(
                    'Single Mothers\nUganda',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 36,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Image(
                    image: AssetImage(
                      kIsWeb
                          ? "images/single_mother.png"
                          : "assets/images/single_mother.png",
                    ),
                    width: 240,
                  ),
                  const Text(
                    'You hold the future in your arms',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 24,
                      fontStyle: FontStyle.italic,
                    ),

                  ),
                  PrimaryActionButton(
                    onPressed: registerCallback,
                    text: "Register",
                    fontSize: 21,
                  ),
                  PrimaryActionButton(
                    onPressed: loginCallback,
                    text: "Login",
                    fontSize: 21,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}