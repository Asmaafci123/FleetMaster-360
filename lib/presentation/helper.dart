import 'package:flutter/material.dart';

Color getTimerColor(int elapsedTime) {
  if (elapsedTime < 300) return Colors.green; // أقل من 5 دقائق
  if (elapsedTime < 900) return Colors.orange; // أقل من 15 دقيقة
  return Colors.red; // أكثر من 15 دقيقة
}