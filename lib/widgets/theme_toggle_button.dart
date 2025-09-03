import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:cartflow/view%20models/providers/theme_notifier_provider.dart';

class ThemeToggleButton extends StatefulWidget {
  const ThemeToggleButton({super.key});

  @override
  State<ThemeToggleButton> createState() => _ThemeToggleButtonState();
}

class _ThemeToggleButtonState extends State<ThemeToggleButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _toggleTheme(BuildContext context) {
    final themeNotifier = context.read<ThemeNotifier>();
    _controller.forward(from: 0).then((_) {
      themeNotifier.toggleLightDark();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeNotifier>(
      builder: (context, themeNotifier, child) {
        final isLight = themeNotifier.themeMode == ThemeMode.light;

        return IconButton(
          onPressed: () => _toggleTheme(context),
          icon: RotationTransition(
            turns: Tween<double>(begin: 0, end: 1).animate(
              CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
            ),
            child: Icon(
              isLight ? Icons.wb_sunny : Icons.nightlight_round,
              color: isLight ? Colors.orange : Colors.yellow,
              size: 26,
            ),
          ),
        );
      },
    );
  }
}
