
import 'package:flutter/material.dart';

class RlcFrequencyResponse extends StatelessWidget {
  final double selectedFrequency;
  final double resonantFrequency;
  final double peakCurrent;
  final double Function(double) currentAtFrequency;

  const RlcFrequencyResponse({
    super.key,
    required this.selectedFrequency,
    required this.resonantFrequency,
    required this.peakCurrent,
    required this.currentAtFrequency,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 240,
      width: double.infinity,
      child: CustomPaint(
        painter: _FrequencyResponsePainter(
          selectedFrequency: selectedFrequency,
          resonantFrequency: resonantFrequency,
          peakCurrent: peakCurrent,
          currentAtFrequency: currentAtFrequency,
          textColor: Theme.of(context).colorScheme.onSurface,
        ),
      ),
    );
  }
}

class _FrequencyResponsePainter extends CustomPainter {
  final double selectedFrequency;
  final double resonantFrequency;
  final double peakCurrent;
  final double Function(double) currentAtFrequency;
  final Color textColor;

  _FrequencyResponsePainter({
    required this.selectedFrequency,
    required this.resonantFrequency,
    required this.peakCurrent,
    required this.currentAtFrequency,
    required this.textColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    const minFrequency = 20.0;
    const maxFrequency = 1000.0;

    const left = 48.0;
    const top = 24.0;

    final right = size.width - 22;
    final bottom = size.height - 42;

    final graphWidth = right - left;
    final graphHeight = bottom - top;

    if (graphWidth <= 0 || graphHeight <= 0) return;

    // Convert amperes to milliamperes.
    final peakMilliAmps = peakCurrent * 1000;

    // Leave some space above the peak.
    final maxCurrent = peakMilliAmps * 1.1;

    // Convert frequency into a horizontal position.
    double xPosition(double f) {
      return left +
          (f - minFrequency) /
              (maxFrequency - minFrequency) *
              graphWidth;
    }

    // Convert current into a vertical position.
    double yPosition(double current) {
      return bottom -
          current / maxCurrent * graphHeight;
    }

    final axisPaint = Paint()
      ..color = textColor.withValues(alpha: 0.5)
      ..strokeWidth = 1;

    final gridPaint = Paint()
      ..color = textColor.withValues(alpha: 0.12)
      ..strokeWidth = 1;

    // Draw the horizontal grid lines and current labels.
    for (int i = 0; i <= 4; i++) {
      final current = peakMilliAmps * i / 4;
      final y = yPosition(current);

      canvas.drawLine(
        Offset(left, y),
        Offset(right, y),
        gridPaint,
      );

      _drawText(
        canvas,
        current.toStringAsFixed(0),
        Offset(left - 6, y - 6),
        alignRight: true,
      );
    }

    // Draw frequency labels.
    for (final f in [20.0, 250.0, 500.0, 750.0, 1000.0]) {
      _drawText(
        canvas,
        f.toStringAsFixed(0),
        Offset(xPosition(f), bottom + 8),
        centered: true,
      );
    }

    // Draw axes.
    canvas.drawLine(
      const Offset(left, top),
      Offset(left, bottom),
      axisPaint,
    );

    canvas.drawLine(
      Offset(left, bottom),
      Offset(right, bottom),
      axisPaint,
    );

    // Axis titles.
    _drawText(
      canvas,
      'Current (mA)',
      const Offset(left, 2),
    );

    _drawText(
      canvas,
      'Frequency (Hz)',
      Offset((left + right) / 2, bottom + 25),
      centered: true,
    );

    // Sample the current at 401 frequencies.
    final frequencies = List<double>.generate(
      401,
      (i) => minFrequency +
          i / 400 * (maxFrequency - minFrequency),
    );

    // Include the exact resonant frequency.
    frequencies.add(resonantFrequency);
    frequencies.sort();

    final responsePath = Path();

    for (int i = 0; i < frequencies.length; i++) {
      final f = frequencies[i];

      final x = xPosition(f);
      final y = yPosition(
        currentAtFrequency(f) * 1000,
      );

      if (i == 0) {
        responsePath.moveTo(x, y);
      } else {
        responsePath.lineTo(x, y);
      }
    }

    // Draw the frequency response curve.
    final curvePaint = Paint()
      ..color = Colors.indigo
      ..strokeWidth = 2.5
      ..style = PaintingStyle.stroke;

    canvas.drawPath(responsePath, curvePaint);

    // Mark the resonant frequency.
    final resonanceX = xPosition(resonantFrequency);

    final resonancePaint = Paint()
      ..color = Colors.teal
      ..strokeWidth = 2;

    canvas.drawLine(
      Offset(resonanceX, top),
      Offset(resonanceX, bottom),
      resonancePaint,
    );

    // Mark the student's selected frequency.
    final selectedX = xPosition(selectedFrequency);

    final selectedY = yPosition(
      currentAtFrequency(selectedFrequency) * 1000,
    );

    canvas.drawCircle(
      Offset(selectedX, selectedY),
      5,
      Paint()..color = Colors.indigo,
    );
  }

  // Helper function for drawing graph labels.
  void _drawText(
    Canvas canvas,
    String text,
    Offset position, {
    bool centered = false,
    bool alignRight = false,
  }) {
    final painter = TextPainter(
      text: TextSpan(
        text: text,
        style: TextStyle(
          color: textColor,
          fontSize: 11,
        ),
      ),
      textDirection: TextDirection.ltr,
    );

    painter.layout();

    double x = position.dx;

    if (centered) {
      x -= painter.width / 2;
    } else if (alignRight) {
      x -= painter.width;
    }

    painter.paint(
      canvas,
      Offset(x, position.dy),
    );
  }

  @override
  bool shouldRepaint(
    covariant _FrequencyResponsePainter oldDelegate,
  ) {
    return true;
  }
}
