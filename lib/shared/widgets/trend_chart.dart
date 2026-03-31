import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../app/models/travel_models.dart';

class TrendChart extends StatelessWidget {
  const TrendChart({super.key, required this.points, required this.color});

  final List<PricePoint> points;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 120,
      child: CustomPaint(
        painter: _TrendChartPainter(points: points, color: color),
        child: Padding(
          padding: const EdgeInsets.only(top: 96),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: points
                .map(
                  (point) => Text(
                    point.label,
                    style: Theme.of(context).textTheme.labelMedium,
                  ),
                )
                .toList(),
          ),
        ),
      ),
    );
  }
}

class _TrendChartPainter extends CustomPainter {
  const _TrendChartPainter({required this.points, required this.color});

  final List<PricePoint> points;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    if (points.length < 2) return;

    final values = points.map((point) => point.value).toList();
    final maxValue = values.reduce(math.max);
    final minValue = values.reduce(math.min);
    final range = (maxValue - minValue).clamp(1, double.infinity);

    final path = Path();
    final fillPath = Path();

    for (var index = 0; index < points.length; index++) {
      final dx = (size.width / (points.length - 1)) * index;
      final normalized = (points[index].value - minValue) / range;
      final dy = (size.height - 28) - normalized * (size.height - 56);
      final point = Offset(dx, dy);

      if (index == 0) {
        path.moveTo(point.dx, point.dy);
        fillPath.moveTo(point.dx, size.height - 28);
        fillPath.lineTo(point.dx, point.dy);
      } else {
        path.lineTo(point.dx, point.dy);
        fillPath.lineTo(point.dx, point.dy);
      }
    }

    fillPath
      ..lineTo(size.width, size.height - 28)
      ..close();

    final fillPaint = Paint()
      ..shader = LinearGradient(
        colors: [color.withValues(alpha: 0.24), color.withValues(alpha: 0.02)],
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
      ).createShader(Offset.zero & size);

    final linePaint = Paint()
      ..color = color
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final dotPaint = Paint()..color = color;
    final gridPaint = Paint()
      ..color = color.withValues(alpha: 0.12)
      ..strokeWidth = 1;

    for (var step = 0; step < 3; step++) {
      final y = (size.height - 28) * (step / 2);
      canvas.drawLine(Offset.zero, Offset(size.width, y), gridPaint);
    }

    canvas.drawPath(fillPath, fillPaint);
    canvas.drawPath(path, linePaint);

    for (var index = 0; index < points.length; index++) {
      final dx = (size.width / (points.length - 1)) * index;
      final normalized = (points[index].value - minValue) / range;
      final dy = (size.height - 28) - normalized * (size.height - 56);
      canvas.drawCircle(Offset(dx, dy), 4.5, dotPaint);
      canvas.drawCircle(Offset(dx, dy), 2.4, Paint()..color = Colors.white);
    }
  }

  @override
  bool shouldRepaint(covariant _TrendChartPainter oldDelegate) {
    return oldDelegate.points != points || oldDelegate.color != color;
  }
}
