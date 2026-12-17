import 'package:flutter/material.dart';
import 'dart:math' as math;
import 'package:fyp_app/widgets/rlc_frequency_response.dart';

class RlcSimulatorScreen extends StatefulWidget {
  const RlcSimulatorScreen({super.key});

  @override
  State<RlcSimulatorScreen> createState() =>
      _RlcSimulatorScreenState();
}

class _RlcSimulatorScreenState
    extends State<RlcSimulatorScreen> {

  // Adjustable circuit parameters.
  double resistance = 100;
  double inductance = 100; // mH
  double capacitance = 10; // μF
  double frequency = 100; // Hz

  // Fixed RMS supply voltage.
  final double supplyVoltage = 10;

  // Convert component values into SI units.
  double get inductanceH => inductance / 1000;
  double get capacitanceF => capacitance / 1000000;

  // Angular frequency: ω = 2πf
  double get angularFrequency =>
      2 * math.pi * frequency;

  // Inductive reactance: XL = ωL
  double get inductiveReactance =>
      angularFrequency * inductanceH;

  // Capacitive reactance: XC = 1/(ωC)
  double get capacitiveReactance =>
      1 / (angularFrequency * capacitanceF);

  // Net reactance: X = XL - XC
  double get netReactance =>
      inductiveReactance - capacitiveReactance;

  // Impedance magnitude: |Z| = √(R² + X²)
  double get impedance => math.sqrt(
        resistance * resistance +
        netReactance * netReactance,
      );

  // Calculate RMS current at any given frequency.
double currentAtFrequency(double f) {
  final omega = 2 * math.pi * f;

  final xl = omega * inductanceH;
  final xc = 1 / (omega * capacitanceF);

  final z = math.sqrt(
    resistance * resistance +
    (xl - xc) * (xl - xc),
  );

  return supplyVoltage / z;
}

// Current at the student's selected frequency.
double get current => currentAtFrequency(frequency);

  // Current phase relative to the supply voltage.
  double get currentPhase =>
      -math.atan2(netReactance, resistance) *
      180 / math.pi;

  // Resonant frequency: f0 = 1/(2π√LC)
  double get resonantFrequency =>
      1 /
      (2 *
          math.pi *
          math.sqrt(inductanceH * capacitanceF));

  // Identify the circuit's behaviour.
  String get circuitBehaviour {
    if (netReactance.abs() < 0.001) {
      return 'At resonance: current and voltage are in phase.';
    }

    if (netReactance > 0) {
      return 'Inductive: current lags voltage.';
    }

    return 'Capacitive: current leads voltage.';
  }

  // Automatically set the frequency to resonance.
  void setToResonance() {
    setState(() {
      frequency = resonantFrequency;
    });
  }

  // Restore the original component values.
  void resetSimulator() {
    setState(() {
      resistance = 100;
      inductance = 100;
      capacitance = 10;
      frequency = 100;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Series RLC Simulator'),
      ),

      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [

          const Text(
            'Explore AC circuit behaviour',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 8),

          const Text(
            'Adjust the circuit components and frequency '
            'to investigate impedance, current and resonance.',
          ),

          const SizedBox(height: 12),

          Text(
            'Supply voltage: $supplyVoltage V RMS',
          ),

          const SizedBox(height: 24),

          // Resistance slider
          _buildSlider(
            title: 'Resistance',
            value: resistance,
            min: 10,
            max: 200,
            unit: 'Ω',
            onChanged: (value) {
              setState(() {
                resistance = value;
              });
            },
          ),

          // Inductance slider
          _buildSlider(
            title: 'Inductance',
            value: inductance,
            min: 20,
            max: 200,
            unit: 'mH',
            onChanged: (value) {
              setState(() {
                inductance = value;
              });
            },
          ),

          // Capacitance slider
          _buildSlider(
            title: 'Capacitance',
            value: capacitance,
            min: 5,
            max: 50,
            unit: 'μF',
            onChanged: (value) {
              setState(() {
                capacitance = value;
              });
            },
          ),

          // Frequency slider
          _buildSlider(
            title: 'Frequency',
            value: frequency,
            min: 20,
            max: 1000,
            unit: 'Hz',
            onChanged: (value) {
              setState(() {
                frequency = value;
              });
            },
          ),

          const SizedBox(height: 20),
          const Text(
            'Frequency Response',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 12),

          RlcFrequencyResponse(
            selectedFrequency: frequency,
            resonantFrequency: resonantFrequency,
            peakCurrent: supplyVoltage / resistance,
            currentAtFrequency: currentAtFrequency,
          ),

          const Text(
            'Purple curve: RMS current\n'
            'Teal line: Resonant frequency\n'
            'Purple dot: Selected frequency',
          ),

          const SizedBox(height: 8),

          const Text(
            'The current axis automatically scales '
            'according to the circuit resistance.',
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey,
            ),
          ),

          const SizedBox(height: 24),
          const Text(
            'Calculated Results',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 12),

          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [

                  _buildResult(
                    'Inductive reactance (XL)',
                    inductiveReactance,
                    'Ω',
                  ),

                  _buildResult(
                    'Capacitive reactance (XC)',
                    capacitiveReactance,
                    'Ω',
                  ),

                  _buildResult(
                    'Impedance magnitude',
                    impedance,
                    'Ω',
                  ),

                  _buildResult(
                    'RMS current',
                    current * 1000,
                    'mA',
                  ),

                  _buildResult(
                    'Current phase',
                    currentPhase,
                    '°',
                  ),

                  _buildResult(
                    'Resonant frequency',
                    resonantFrequency,
                    'Hz',
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 16),

          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Text(circuitBehaviour),
            ),
          ),

          const SizedBox(height: 16),

          ElevatedButton(
            onPressed: setToResonance,
            child: const Text(
              'Set frequency to resonance',
            ),
          ),

          OutlinedButton(
            onPressed: resetSimulator,
            child: const Text('Reset Simulator'),
          ),
        ],
      ),
    );
  }

  // Reusable slider widget.
  Widget _buildSlider({
    required String title,
    required double value,
    required double min,
    required double max,
    required String unit,
    required ValueChanged<double> onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '$title: ${value.toStringAsFixed(1)} $unit',
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),

        Slider(
          value: value,
          min: min,
          max: max,
          onChanged: onChanged,
        ),
      ],
    );
  }

  // Reusable calculated result widget.
  Widget _buildResult(
    String label,
    double value,
    String unit,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Expanded(
            child: Text(label),
          ),

          const SizedBox(width: 12),

          Text(
            '${value.toStringAsFixed(2)} $unit',
            style: const TextStyle(
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
