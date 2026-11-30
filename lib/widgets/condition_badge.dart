import 'package:flutter/material.dart';

class ConditionBadge extends StatelessWidget {
  final String condition;

  const ConditionBadge({super.key, required this.condition});

  @override
  Widget build(BuildContext context) {
    final (bgColor, textColor) = switch (condition.toLowerCase()) {
      'new' => (Colors.green.shade100, Colors.green.shade900),
      'like new' => (Colors.blue.shade100, Colors.blue.shade900),
      'good' => (Colors.amber.shade100, Colors.amber.shade900),
      'fair' => (Colors.orange.shade100, Colors.orange.shade900),
      _ => (Colors.grey.shade200, Colors.grey.shade800), // Worn / Used
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        condition,
        style: TextStyle(
          color: textColor,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}