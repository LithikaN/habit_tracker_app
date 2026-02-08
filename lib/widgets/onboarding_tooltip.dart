import 'package:flutter/material.dart';

class OnboardingTooltip extends StatelessWidget {
  final Widget child;
  final String message;
  final bool show;

  const OnboardingTooltip({
    super.key, 
    required this.child, 
    required this.message, 
    this.show = false
  });

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: message,
      triggerMode: TooltipTriggerMode.tap,
      decoration: BoxDecoration(
        color: Colors.deepPurple,
        borderRadius: BorderRadius.circular(8),
      ),
      showDuration: const Duration(seconds: 3),
      child: child,
    );
  }
}