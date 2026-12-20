
import 'package:flutter/material.dart';
import 'dart:math' as math;
import '../theme/app_theme.dart';

class Visualizer extends StatefulWidget {
  const Visualizer({super.key});

  @override
  State<Visualizer> createState() => _VisualizerState();
}

class _VisualizerState extends State<Visualizer>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        return CustomPaint(
          size: const Size(double.infinity, 80),
          painter: _VisualizerPainter(_controller.value),
        );
      },
    );
  }
}

class _VisualizerPainter extends CustomPainter {
  final double animValue;
  _VisualizerPainter(this.animValue);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..shader = AppTheme.mainGradient.createShader(
        Rect.fromLTWH(0, 0, size.width, size.height),
      )
      ..style = PaintingStyle.fill;

    const barCount = 28;
    final barWidth = size.width / (barCount * 1.8);
    final spacing = barWidth * 0.8;

    for (int i = 0; i < barCount; i++) {
      final randomHeight =
          20 + (math.sin(i * 0.7 + animValue * math.pi * 2) + 1) * 25;
      final x = i * (barWidth + spacing);
      final rect = RRect.fromRectAndRadius(
        Rect.fromLTWH(x, size.height - randomHeight, barWidth, randomHeight),
        const Radius.circular(6),
      );
      canvas.drawRRect(rect, paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
