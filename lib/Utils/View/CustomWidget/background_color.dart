import 'package:flutter/material.dart';

class AppBackground extends StatelessWidget {
  final Widget child;

  const AppBackground({
    super.key,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xFF05000F),
            Color(0xFF201A43),
          ],
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent, // important
        body: child,
      ),
    );
  }
}

