import 'package:flutter/material.dart';

import '../constants.dart';

class WinAnimationWrapper extends StatelessWidget {
  final Widget child;
  final bool isWon;

  const WinAnimationWrapper({super.key, required this.child, required this.isWon});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 1.0, end: isWon ? 1.05 : 1.0),
      duration: const Duration(milliseconds: 300),
      builder: (_, scale, child) => Transform.scale(scale: scale, child: child),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: isWon ? theme.colorScheme.secondary : theme.cardTheme.color,
          borderRadius: BorderRadius.circular(15),
          boxShadow: isWon ? [BoxShadow(color: theme.colorScheme.secondary, blurRadius: 20)] : [],
        ),
        child: child,
      ),
    );
  }
}