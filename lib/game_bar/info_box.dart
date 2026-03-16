import 'package:flutter/material.dart';
import '../constants.dart';

class InfoBox extends StatelessWidget {
  final String label;
  final String value;

  const InfoBox({
    super.key,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Column(
      children: [
        Text(
          label,
          style: textTheme.bodyMedium,
        ),
        Text(
          value,
          style: textTheme.headlineSmall,
        ),
      ],
    );
  }
}