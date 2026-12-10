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
      body: Center(
  child: Column(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      Text('Resistance: $resistance kΩ'),

      Text('Capacitance: $capacitance μF'),

      Text('Supply Voltage: $supplyVoltage V'),

      const SizedBox(height: 20),

      Text(
        'Time Constant: ${timeConstant.toStringAsFixed(2)} s',
      ),

      Text(
        'Voltage at 1s: ${capacitorVoltage(1).toStringAsFixed(2)} V',
      ),
    ],
  ),
),
    );
  }
}