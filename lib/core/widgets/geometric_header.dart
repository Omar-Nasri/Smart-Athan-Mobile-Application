import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

/// Header band with a restrained eight-point-star pattern (ARCHITECTURE §11:
/// "subtle geometric pattern only on the Home header").
class GeometricHeader extends StatelessWidget {
  const GeometricHeader({super.key, required this.child, this.height = 180});

  final Widget child;
  final double height;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final start = scheme.brightness == Brightness.light ? scheme.primary : scheme.primaryContainer;
    final end = scheme.brightness == Brightness.light
        ? Color.lerp(scheme.primary, scheme.tertiary, 0.6)!
        : scheme.surfaceContainerHigh;
    return Container(
      height: height,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: AlignmentDirectional.topStart,
          end: AlignmentDirectional.bottomEnd,
          colors: [start, end],
        ),
        borderRadius: const BorderRadius.vertical(bottom: Radius.circular(28)),
      ),
      child: CustomPaint(
        painter: _StarPatternPainter(scheme.secondary.withValues(alpha: 0.16)),
        child: SafeArea(
          bottom: false,
          child: Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(20, 12, 20, 20),
            child: child,
          ),
        ),
      ),
    );
  }
}

class _StarPatternPainter extends CustomPainter {
  _StarPatternPainter(this.color);

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;
    const cell = 56.0;
    for (var y = cell / 2; y < size.height + cell; y += cell) {
      for (var x = cell / 2; x < size.width + cell; x += cell) {
        _star(canvas, Offset(x, y), cell * 0.34, paint);
      }
    }
  }

  /// Eight-point star made of two overlapping squares.
  void _star(Canvas canvas, Offset c, double r, Paint paint) {
    for (final rotation in [0.0, math.pi / 4]) {
      final path = Path();
      for (var i = 0; i < 4; i++) {
        final a = rotation + i * math.pi / 2 + math.pi / 4;
        final p = c + Offset(math.cos(a) * r, math.sin(a) * r);
        i == 0 ? path.moveTo(p.dx, p.dy) : path.lineTo(p.dx, p.dy);
      }
      path.close();
      canvas.drawPath(path, paint);
    }
  }

  @override
  bool shouldRepaint(_StarPatternPainter oldDelegate) => oldDelegate.color != color;
}
