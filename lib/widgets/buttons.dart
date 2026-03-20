import 'package:flutter/material.dart';


class PrimaryActionButton extends StatelessWidget {
  final String text;
  final String nullText;
  final VoidCallback? onPressed;
  final double fontSize;
  const PrimaryActionButton({
    required this.text,
    required this.onPressed,
    this.fontSize=24,
    nullText,
    super.key,
  }) : nullText = nullText ?? text;

  @override
  Widget build(BuildContext context) {
    final ColorScheme cs = Theme.of(context).colorScheme;
    return OutlinedButton(
      onPressed: onPressed,
      style: ButtonStyle(
        backgroundColor: WidgetStatePropertyAll(
          cs.primaryContainer,
        ),
        foregroundColor: WidgetStatePropertyAll(
          cs.onPrimaryContainer,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Text(
          onPressed != null ? text : nullText,
          style: TextStyle(
            fontSize: fontSize,
          ),
          ),
      ),
    );
  }
}

class PrimaryActionButtonWithIcon extends StatelessWidget {
  final String text;
  final Icon icon;
  final String nullText;
  final VoidCallback? onPressed;
  final double fontSize;
  const PrimaryActionButtonWithIcon({
    required this.text,
    required this.icon,
    required this.onPressed,
    this.fontSize=24,
    nullText,
    super.key,
  }) : nullText = nullText ?? text;

  @override
  Widget build(BuildContext context) {
    final ColorScheme cs = Theme.of(context).colorScheme;
    return OutlinedButton.icon(
      onPressed: onPressed,
      label: Text(
        onPressed != null ? text : nullText,
        style: TextStyle(
          fontSize: fontSize,
        ),
      ),
      icon: icon,
      style: ButtonStyle(
        backgroundColor: WidgetStatePropertyAll(
          cs.primaryContainer,
        ),
        foregroundColor: WidgetStatePropertyAll(
          cs.onPrimaryContainer,
        ),
        padding: WidgetStatePropertyAll(
          EdgeInsets.all(12),
        ),
      ),    );
  }
}

class LogoutButton extends StatelessWidget {
  final VoidCallback onPressed;

  const LogoutButton({
    super.key,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: onPressed,
      icon: const Icon(Icons.logout),
      iconSize: 36,
      tooltip: 'Logout',
    );
  }
}


class HomeButton extends StatelessWidget {
  final VoidCallback onPressed;

  const HomeButton({
    super.key,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return IconButton(
        onPressed: onPressed,
        icon: const Icon(Icons.home),
        iconSize: 36,
        tooltip: 'Home',
      );
  }
}
