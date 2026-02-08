import 'package:flutter/services.dart';

class HapticService {
  static void light() => HapticFeedback.lightImpact();
  static void medium() => HapticFeedback.mediumImpact();
  static void success() => HapticFeedback.vibrate(); // Heavier feel for rewards
  static void heavy() => HapticFeedback.heavyImpact();
}