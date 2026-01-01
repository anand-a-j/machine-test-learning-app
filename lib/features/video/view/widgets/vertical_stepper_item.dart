import 'package:flutter/material.dart';
import 'package:trogon_learning/core/extension/color_extension.dart';

class VerticalStepperItem extends StatelessWidget {
  final Widget child;
  final bool isCompleted;
  final bool isFirst;
  final bool isLast;

  const VerticalStepperItem({
    super.key,
    required this.child,
    this.isCompleted = false,
    this.isFirst = false,
    this.isLast = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: [
            if (!isFirst) _DottedLine(height: 16),
            _StepIndicator(isCompleted: isCompleted),
            if (!isLast) _DottedLine(height: 16),
          ],
        ),

        const SizedBox(width: 12),
        Expanded(
          child: Container(
            height: 82,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 6,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: child,
          ),
        ),
      ],
    );
  }
}

class _StepIndicator extends StatelessWidget {
  final bool isCompleted;

  const _StepIndicator({required this.isCompleted});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 29,
      width: 29,
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: isCompleted ? Colors.green : context.onPrimary,
        shape: BoxShape.circle,
      ),
      child: Center(
        child: isCompleted
            ? const Icon(Icons.check, size: 14, color: Colors.white)
            : Icon(Icons.lock, color: context.secondary, size: 14),
      ),
    );
  }
}

class _DottedLine extends StatelessWidget {
  final double height;

  const _DottedLine({required this.height});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: List.generate(
          4,
          (_) => Container(
            width: 2,
            height: 2,
            decoration: BoxDecoration(
              color: Colors.black.withOpacity(0.6),
              shape: BoxShape.circle,
            ),
          ),
        ),
      ),
    );
  }
}
