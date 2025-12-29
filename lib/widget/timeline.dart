import 'package:flutter/material.dart';

class TimelineLine extends StatelessWidget {
  final bool isActive;

  const TimelineLine({super.key, required this.isActive});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 40,
      height: 2,
      margin: const EdgeInsets.only(bottom: 24),
      color: isActive ? Colors.green : Colors.grey.shade300,
    );
  }
}