import 'dart:ui';
import 'package:flutter/material.dart';
import 'dart:math' as math;

class MainProgressCard extends StatelessWidget {
  final int steps, goal;
  const MainProgressCard({super.key, required this.steps, this.goal = 10000});

  @override
  Widget build(BuildContext context) {
    final progress = (steps / goal).clamp(0.0, 1.0);
    return ClipRRect(
      borderRadius: BorderRadius.circular(32),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(32),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.05),
            borderRadius: BorderRadius.circular(32),
            border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
          ),
          child: Column(
            children: [
              Stack(
                alignment: Alignment.center,
                children: [
                  SizedBox(
                    height: 220,
                    width: 220,
                    child: CustomPaint(
                      painter: RingPainter(
                        progress: progress,
                        color: const Color(0xFFD4FF00),
                      ),
                    ),
                  ),
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.bolt, color: Color(0xFFD4FF00), size: 40),
                      Text('$steps', style: const TextStyle(fontSize: 54, fontWeight: FontWeight.w900, letterSpacing: -3)),
                      const Text('STEPS TODAY', style: TextStyle(color: Colors.white38, fontWeight: FontWeight.w900, letterSpacing: 1, fontSize: 12)),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 32),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _info('${(progress * 100).toInt()}%', 'GOAL'),
                  _divider(),
                  _info('${(goal - steps).clamp(0, goal)}', 'LEFT'),
                  _divider(),
                  _info('4.8', 'KM'),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _info(String val, String label) => Column(
    children: [
      Text(val, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w900)),
      Text(label, style: const TextStyle(fontSize: 10, color: Colors.white38, fontWeight: FontWeight.bold)),
    ],
  );

  Widget _divider() => Container(height: 24, width: 1, color: Colors.white12);
}

class RingPainter extends CustomPainter {
  final double progress;
  final Color color;
  RingPainter({required this.progress, required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;
    const strokeWidth = 12.0;

    final backgroundPaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.05)
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth;

    final progressPaint = Paint()
      ..shader = LinearGradient(
        colors: [color.withValues(alpha: 0.4), color],
        begin: Alignment.topRight,
        end: Alignment.bottomLeft,
      ).createShader(Rect.fromCircle(center: center, radius: radius))
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    canvas.drawCircle(center, radius - strokeWidth / 2, backgroundPaint);
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius - strokeWidth / 2),
      -math.pi / 2,
      2 * math.pi * progress,
      false,
      progressPaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
