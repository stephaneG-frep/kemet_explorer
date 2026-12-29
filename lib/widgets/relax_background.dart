import 'package:flutter/material.dart';

class RelaxBackground extends StatelessWidget {
  const RelaxBackground({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return IgnorePointer(
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: isDark
                ? const [
                    Color(0xFF0B1B2E),
                    Color(0xFF10253D),
                    Color(0xFF142B46),
                  ]
                : const [
                    Color(0xFFF3E9D2),
                    Color(0xFFE6DBC1),
                    Color(0xFFD4C6A2),
                  ],
          ),
        ),
      ),
    );
  }
}
