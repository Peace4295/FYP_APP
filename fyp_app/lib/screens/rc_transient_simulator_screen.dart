import 'package:flutter/material.dart';
import 'dart:math';


class RcTransientSimulatorScreen extends StatefulWidget {
  const RcTransientSimulatorScreen({super.key});

  @override
  State<RcTransientSimulatorScreen> createState() =>
      _RcTransientSimulatorScreenState();
}

class _RcTransientSimulatorScreenState
    extends State<RcTransientSimulatorScreen> {

  // Initial circuit values
  double resistance = 10.0; // kΩ
  double capacitance = 100.0; // μF
  double supplyVoltage = 5.0; // V

  bool isCharging = true;

  //calc the time constant in seconds
  double get timeConstant {
    return (resistance * capacitance) / 1000;
  }
  // Calculate capacitor voltage at a given time.
double capacitorVoltage(double time) {
  if (isCharging) {
    // Charging from 0 V towards the supply voltage.
    return supplyVoltage *
        (1 - exp(-time / timeConstant));
  } else {
    // Discharging from the initial voltage towards 0 V.
    return supplyVoltage *
        exp(-time / timeConstant);
  }
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('RC Transient Simulator'),
      ),
      body: ListView(
  padding: const EdgeInsets.all(20),
  children: [
    // Charging and discharging mode selector
Row(
  mainAxisAlignment: MainAxisAlignment.center,
  children: [
    ChoiceChip(
      label: const Text('Charging'),
      selected: isCharging,
      onSelected: (_) {
        setState(() {
          isCharging = true;
        });
      },
    ),

    const SizedBox(width: 12),

    ChoiceChip(
      label: const Text('Discharging'),
      selected: !isCharging,
      onSelected: (_) {
        setState(() {
          isCharging = false;
        });
      },
    ),
  ],
),

const SizedBox(height: 24),
// RC circuit schematic
Card(
  child: Padding(
    padding: const EdgeInsets.all(12),
    child: Column(
      children: [

        SizedBox(
          height: 160,
          width: double.infinity,

          child: CustomPaint(
            painter: RcCircuitPainter(
              isCharging: isCharging,
            ),
          ),
        ),

        Text(
          isCharging
              ? 'RC Charging Circuit'
              : 'RC Discharging Circuit',
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    ),
  ),
),

const SizedBox(height: 24),
// Capacitor voltage-time graph
const Text(
  'Capacitor Voltage (V)',
  style: TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.bold,
  ),
),

const SizedBox(height: 12),

Card(
  child: Padding(
    padding: const EdgeInsets.all(12),
    child: SizedBox(
      height: 220,
      width: double.infinity,

      child: CustomPaint(
        painter: RcGraphPainter(

          // Calculate 101 voltage values
          // between 0 and 5 seconds.
          voltages: List.generate(
            101,
            (i) => capacitorVoltage(i * 0.05),
          ),

          maxVoltage: supplyVoltage,
          timeConstant: timeConstant,
        ),
      ),
    ),
  ),
),

const Center(
  child: Text('Time (0–5 seconds)'),
),

const SizedBox(height: 24),

    // Resistance slider
    _buildSliderControl(
      label: 'Resistance (R)',
      value: resistance,
      min: 1,
      max: 20,
      unit: 'kΩ',
      onChanged: (newValue) {
        setState(() {
          resistance = newValue;
        });
      },
    ),

    const SizedBox(height: 20),

    // Capacitance slider
    _buildSliderControl(
      label: 'Capacitance (C)',
      value: capacitance,
      min: 10,
      max: 200,
      unit: 'μF',
      onChanged: (newValue) {
        setState(() {
          capacitance = newValue;
        });
      },
    ),

    const SizedBox(height: 20),

    // Supply voltage slider
    _buildSliderControl(
      label: isCharging ? 'Supply Voltage' : 'Initial Voltage',
      value: supplyVoltage,
      min: 1,
      max: 20,
      unit: 'V',
      onChanged: (newValue) {
        setState(() {
          supplyVoltage = newValue;
        });
      },
    ),

    const SizedBox(height: 24),

    // Results
    const Text(
      'Results',
      style: TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.bold,
      ),
    ),

    const SizedBox(height: 12),

    Text(
      'Time Constant: ${timeConstant.toStringAsFixed(2)} s',
    ),

    Text(
      'Voltage at 1s: ${capacitorVoltage(1).toStringAsFixed(2)} V',
    ),
    const SizedBox(height: 24),

// Reset all circuit parameters
OutlinedButton.icon(
  onPressed: () {
    setState(() {
      resistance = 10.0;
      capacitance = 100.0;
      supplyVoltage = 5.0;
      isCharging = true;
    });
  },

  icon: const Icon(Icons.refresh),
  label: const Text('Reset'),
),
const SizedBox(height: 24),

Card(
  child: Padding(
    padding: const EdgeInsets.all(16),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        const Row(
          children: [
            Icon(Icons.lightbulb_outline),
            SizedBox(width: 8),
            Text(
              'Why did this happen?',
              style: TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),

        const SizedBox(height: 12),

        Text(
          isCharging
              ? 'The capacitor charges towards the supply voltage.'
              : 'The capacitor releases its stored energy through the resistor.',
        ),

        const SizedBox(height: 12),

        Text(
          'The time constant is ${timeConstant.toStringAsFixed(2)} seconds.',
        ),

        Text(
          'At t = τ, the capacitor voltage is '
          '${capacitorVoltage(timeConstant).toStringAsFixed(2)} V.',
        ),

        const SizedBox(height: 12),

        Text(
          isCharging
              ? 'After one time constant, the capacitor reaches approximately 63.2% of its final voltage.'
              : 'After one time constant, the capacitor retains approximately 36.8% of its initial voltage.',
        ),

        const SizedBox(height: 12),

        const Text(
          'Increasing resistance or capacitance increases the time constant, making charging and discharging slower.',
        ),
      ],
    ),
  ),
),
  ],
),
    );
  }
  // Reusable slider for circuit parameters
Widget _buildSliderControl({
  required String label,
  required double value,
  required double min,
  required double max,
  required String unit,
  required ValueChanged<double> onChanged,
}) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
            ),
          ),

          Text('${value.toStringAsFixed(1)} $unit'),
        ],
      ),

      Slider(
        value: value,
        min: min,
        max: max,
        divisions: 19,
        onChanged: onChanged,
      ),
    ],
  );
}
}

// Draws the capacitor voltage-time graph.
// Draws the capacitor voltage-time graph.
class RcGraphPainter extends CustomPainter {

  final List<double> voltages;
  final double maxVoltage;
  final double timeConstant;

  RcGraphPainter({
    required this.voltages,
    required this.maxVoltage,
    required this.timeConstant,
  });

  @override
  void paint(Canvas canvas, Size size) {

    // Graph boundaries
    const double left = 40;
    const double top = 25;

    final double right = size.width - 15;
    final double bottom = size.height - 30;

    final double graphWidth = right - left;
    final double graphHeight = bottom - top;

    // Maximum displayed time in seconds
    const double maxTime = 5.0;

    // Gridline style
    final gridPaint = Paint()
      ..color = Colors.grey.shade300
      ..strokeWidth = 1;

    // Axis style
    final axisPaint = Paint()
      ..color = Colors.grey
      ..strokeWidth = 1.5;

    // --------------------------------------------------
    // HELPER FUNCTION FOR DRAWING TEXT
    // --------------------------------------------------

    void drawLabel(String text, double x, double y) {
      final textPainter = TextPainter(
        text: TextSpan(
          text: text,
          style: const TextStyle(
            color: Colors.black54,
            fontSize: 10,
          ),
        ),
        textDirection: TextDirection.ltr,
      );

      textPainter.layout();
      textPainter.paint(canvas, Offset(x, y));
    }

    // --------------------------------------------------
    // HORIZONTAL AND VERTICAL GRIDLINES
    // --------------------------------------------------

    for (int i = 0; i <= 5; i++) {

      final x = left + (i / 5) * graphWidth;

      final y = bottom - (i / 5) * graphHeight;

      // Vertical gridline
      canvas.drawLine(
        Offset(x, top),
        Offset(x, bottom),
        gridPaint,
      );

      // Horizontal gridline
      canvas.drawLine(
        Offset(left, y),
        Offset(right, y),
        gridPaint,
      );

      // Time axis label
      drawLabel('$i', x - 3, bottom + 6);

      // Voltage axis label
      final voltage = maxVoltage * i / 5;

      drawLabel(
        voltage.toStringAsFixed(1),
        5,
        y - 6,
      );
    }

    // --------------------------------------------------
    // DRAW AXES
    // --------------------------------------------------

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

    // --------------------------------------------------
    // DRAW VOLTAGE CURVE
    // --------------------------------------------------

    final curvePaint = Paint()
      ..color = Colors.indigo
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke;

    final path = Path();

    for (int i = 0; i < voltages.length; i++) {

      final x = left +
          (i / (voltages.length - 1)) * graphWidth;

      final y = bottom -
          (voltages[i] / maxVoltage) * graphHeight;

      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
    }

    canvas.drawPath(path, curvePaint);

    // --------------------------------------------------
    // TIME CONSTANT MARKER
    // --------------------------------------------------

    if (timeConstant <= maxTime) {

      final tauX = left +
          (timeConstant / maxTime) * graphWidth;

      final tauPaint = Paint()
        ..color = Colors.teal
        ..strokeWidth = 2;

      canvas.drawLine(
        Offset(tauX, top),
        Offset(tauX, bottom),
        tauPaint,
      );

      drawLabel(
        'τ = ${timeConstant.toStringAsFixed(2)}s',
        tauX,
        top - 18,
      );
    }
  }

  @override
  bool shouldRepaint(covariant RcGraphPainter oldDelegate) {
    return true;
  }
}

// Draws the RC circuit schematic.
class RcCircuitPainter extends CustomPainter {

  final bool isCharging;

  RcCircuitPainter({
    required this.isCharging,
  });

  @override
  void paint(Canvas canvas, Size size) {

    final wirePaint = Paint()
      ..color = Colors.black87
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;

    // Scale the circuit to fit the available screen.
    final scale = min(
      size.width / 320,
      size.height / 160,
    );

    canvas.save();

    canvas.translate(
      (size.width - 320 * scale) / 2,
      (size.height - 160 * scale) / 2,
    );

    canvas.scale(scale);

    // Helper function to draw wires.
    void drawLine(double x1, double y1,
        double x2, double y2) {
      canvas.drawLine(
        Offset(x1, y1),
        Offset(x2, y2),
        wirePaint,
      );
    }

    // Helper function to draw text labels.
    void drawLabel(String text, double x, double y) {
      final textPainter = TextPainter(
        text: TextSpan(
          text: text,
          style: const TextStyle(
            color: Colors.black87,
            fontSize: 13,
          ),
        ),
        textDirection: TextDirection.ltr,
      );

      textPainter.layout();
      textPainter.paint(canvas, Offset(x, y));
    }

    // ---------------------------------------
    // RESISTOR
    // ---------------------------------------

    drawLine(45, 35, 110, 35);

    canvas.drawRect(
      const Rect.fromLTWH(110, 25, 70, 20),
      wirePaint,
    );

    drawLine(180, 35, 260, 35);

    drawLabel('R', 140, 5);

    // ---------------------------------------
    // CAPACITOR
    // ---------------------------------------

    drawLine(260, 35, 260, 75);

    // Two capacitor plates
    drawLine(240, 75, 280, 75);
    drawLine(240, 87, 280, 87);

    drawLine(260, 87, 260, 135);

    drawLabel('C', 290, 73);
    drawLabel('+', 225, 60);
    drawLabel('−', 225, 87);

    // Bottom wire
    drawLine(260, 135, 45, 135);

    // ---------------------------------------
    // CHARGING / DISCHARGING
    // ---------------------------------------

    if (isCharging) {

      // Draw the voltage source.
      drawLine(45, 35, 45, 65);

      canvas.drawCircle(
        const Offset(45, 85),
        20,
        wirePaint,
      );

      drawLine(45, 105, 45, 135);

      drawLabel('+', 40, 69);
      drawLabel('−', 40, 85);
      drawLabel('Vs', 75, 78);

    } else {

      // Discharging: voltage source removed.
      drawLine(45, 35, 45, 135);
    }

    canvas.restore();
  }

  @override
  bool shouldRepaint(
    covariant RcCircuitPainter oldDelegate,
  ) {
    return oldDelegate.isCharging != isCharging;
  }
}