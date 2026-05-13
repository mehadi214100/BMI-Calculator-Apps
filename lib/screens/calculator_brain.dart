import 'package:flutter/material.dart';
import 'dart:math';

class CalculatorBrain {
  CalculatorBrain({required this.height, required this.weight});

  final double height;
  final double weight;
  late double _bmi;

  String calculateBMI() {
    _bmi = weight / pow(height / 100, 2);
    return _bmi.toStringAsFixed(1);
  }

  String getResult() {
    if (_bmi >= 25) {
      return 'Overweight';
    } else if (_bmi > 18.5) {
      return 'Normal';
    } else {
      return 'Underweight';
    }
  }

  String getInterpretation() {
    if (_bmi >= 25) {
      return 'আপনার ওজন স্বাভাবিকের চেয়ে বেশি। নিয়মিত ব্যায়াম করার চেষ্টা করুন।';
    } else if (_bmi >= 18.5) {
      return 'চমৎকার! আপনার ওজন একদম স্বাভাবিক আছে। এভাবেই ধরে রাখুন।';
    } else {
      return 'আপনার ওজন স্বাভাবিকের চেয়ে কম। পুষ্টিকর খাবার বেশি করে খান।';
    }
  }

  Color getColor() {
    if (_bmi >= 25) {
      return Colors.redAccent;
    } else if (_bmi >= 18.5) {
      return Colors.green;
    } else {
      return Colors.orange;
    }
  }
}