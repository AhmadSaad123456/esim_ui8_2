import 'dart:math';
import 'package:flutter/material.dart';

/// A rectangular container displaying a square circular gauge (fits within the smaller dimension),
/// with custom width & height, showing remaining vs total data with animated transitions.
class DataRemainingWidget extends StatefulWidget {
  /// Total amount of data (GB).
  final double totalData;

  /// Remaining data amount (GB).
  final double remainingData;

  /// Widget width in pixels.
  final double width;

  /// Widget height in pixels.
  final double height;

  const DataRemainingWidget({
    Key? key,
    required this.totalData,
    required this.remainingData,
    required this.width,
    required this.height,
  }) : super(key: key);

  @override
  State<DataRemainingWidget> createState() => _DataRemainingWidgetState();
}

class _DataRemainingWidgetState extends State<DataRemainingWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;
  double _currentPercent = 0.0;

  @override
  void initState() {
    super.initState();
    _currentPercent = (widget.remainingData / widget.totalData).clamp(0.0, 1.0);

    _controller = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _animation = Tween<double>(
      begin: _currentPercent,
      end: _currentPercent,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeOut,
      ),
    );
  }

  @override
  void didUpdateWidget(DataRemainingWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    final double newPercent =
    (widget.remainingData / widget.totalData).clamp(0.0, 1.0);

    if (newPercent != _currentPercent) {
      _currentPercent = newPercent;
      _animation = Tween<double>(
        begin: _animation.value,
        end: newPercent,
      ).animate(
        CurvedAnimation(
          parent: _controller,
          curve: Curves.easeOut,
        ),
      );
      _controller
        ..reset()
        ..forward();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Use the smaller dimension to size the circular gauge
    final double size = min(widget.width, widget.height);

    // Arc parameters
    const double startAngle = 1.42 * pi / 2; // 225° in radians
    const double sweepAngleFull = 3 * pi / 1.9; // ~270° in radians

    // Moderately increased stroke for a slightly thicker arc
    final double stroke = size * 0.12;
    final double inner = size - stroke * 2;

    return SizedBox(
      width: widget.width,
      height: widget.height,
      child: AnimatedBuilder(
        animation: _animation,
        builder: (context, _) {
          return Stack(
            alignment: Alignment.center,
            clipBehavior: Clip.none,
            children: [
              // Dots along the arc
              CustomPaint(
                size: Size(size, size),
                painter: _DotsPainter(
                  dotCount: 12,
                  dotRadius: size * 0.02,
                  startAngle: startAngle,
                  sweepAngle: sweepAngleFull,
                  distance: (size / 2) + stroke / 2 + size * 0.02,
                ),
              ),
              // Background arc
              CustomPaint(
                size: Size(size, size),
                painter: _ArcPainter(
                  color: Colors.grey.shade300,
                  strokeWidth: stroke,
                  startAngle: startAngle,
                  sweepAngle: sweepAngleFull,
                ),
              ),
              // Foreground (progress) arc with animation
              CustomPaint(
                size: Size(size, size),
                painter: _ArcPainter(
                  color: Colors.black87,
                  strokeWidth: stroke,
                  startAngle: startAngle,
                  sweepAngle: sweepAngleFull * _animation.value,
                ),
              ),
              // Center circle with text
              Container(
                width: inner,
                height: inner,
                decoration: BoxDecoration(
                  color: Colors.green.shade50,
                  shape: BoxShape.circle,
                ),
                alignment: Alignment.center,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text.rich(
                      TextSpan(
                        children: [
                          TextSpan(
                            text: '${widget.remainingData.toStringAsFixed(2)} ',
                            style: TextStyle(
                              fontSize: size * 0.24,
                              fontWeight: FontWeight.bold,
                              color: Colors.black87,
                            ),
                          ),
                          TextSpan(
                            text: 'GB',
                            style: TextStyle(
                              fontSize: size * 0.08,
                              fontWeight: FontWeight.w500,
                              color: Colors.black54,
                            ),
                          ),
                        ],
                      ),
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: size * 0.02),
                    Text(
                      'Remaining Data',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: size * 0.06,
                        fontWeight: FontWeight.w500,
                        color: Colors.black54,
                      ),
                    ),
                  ],
                ),
              ),
              // 0% label aligned with first dot
              Positioned(
                left: (widget.width - size) / 2 +
                    size / 2 +
                    (size / 2 + stroke / 2 + size * 0.02) *
                        cos(startAngle) -
                    size * 0.06,
                top: widget.height / 2 +
                    (size / 2 + stroke / 2 + size * 0.02) *
                        sin(startAngle) -
                    size * 0.03,
                child: Text(
                  '0%',
                  style: TextStyle(
                    fontSize: size * 0.06,
                    color: Colors.black54,
                  ),
                ),
              ),
              // 100% label aligned with last dot
              Positioned(
                left: (widget.width - size) / 2 +
                    size / 2 +
                    (size / 2 + stroke / 2 + size * 0.02) *
                        cos(startAngle + sweepAngleFull) -
                    size * 0.08,
                top: widget.height / 2 +
                    (size / 2 + stroke / 2 + size * 0.02) *
                        sin(startAngle + sweepAngleFull) -
                    size * 0.03,
                child: Text(
                  '100%',
                  style: TextStyle(
                    fontSize: size * 0.06,
                    color: Colors.black54,
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}


class _ArcPainter extends CustomPainter {
  final double startAngle;
  final double sweepAngle;
  final double strokeWidth;
  final Color color;

  _ArcPainter({
    required this.startAngle,
    required this.sweepAngle,
    required this.strokeWidth,
    required this.color,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Rect.fromLTWH(
      strokeWidth / 2,
      strokeWidth / 2,
      size.width - strokeWidth,
      size.height - strokeWidth,
    );

    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    canvas.drawArc(rect, startAngle, sweepAngle, false, paint);
  }

  @override
  bool shouldRepaint(covariant _ArcPainter old) {
    return old.startAngle != startAngle ||
        old.sweepAngle != sweepAngle ||
        old.color != color;
  }
}

class _DotsPainter extends CustomPainter {
  final int dotCount;
  final double dotRadius;
  final double startAngle;
  final double sweepAngle;
  final double distance;

  _DotsPainter({
    required this.dotCount,
    required this.dotRadius,
    required this.startAngle,
    required this.sweepAngle,
    required this.distance,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = Colors.grey.shade800;
    final center = Offset(size.width / 2, size.height / 2);

    for (int i = 0; i < dotCount; i++) {
      final angle = (2 * pi / dotCount) * i;
      double rel = (angle - startAngle) % (2 * pi);
      if (rel < 0) rel += 2 * pi;
      if (rel > sweepAngle) continue;

      final dx = center.dx + distance * cos(angle);
      final dy = center.dy + distance * sin(angle);
      canvas.drawCircle(Offset(dx, dy), dotRadius, paint);
    }
  }

  @override
  bool shouldRepaint(covariant _DotsPainter old) => false;
}
