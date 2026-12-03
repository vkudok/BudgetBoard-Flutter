import 'package:flutter/material.dart';

class ContentSurface extends StatelessWidget {
  const ContentSurface({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: const Color(0xFFF7F7F4),
        borderRadius: BorderRadius.circular(16),
      ),
      child: child,
    );
  }
}
