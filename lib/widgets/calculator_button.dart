import 'package:flutter/material.dart';
import '../constants.dart';

class CalculatorButton extends StatefulWidget {
  final String label;
  final VoidCallback onTap;
  final VoidCallback? onLongPress;
  final bool isAccent;
  final bool isSecondary;
  final double flex;

  const CalculatorButton({
    super.key,
    required this.label,
    required this.onTap,
    this.onLongPress,
    this.isAccent = false,
    this.isSecondary = false,
    this.flex = 1,
  });

  @override
  State<CalculatorButton> createState() => _CalculatorButtonState();
}

class _CalculatorButtonState extends State<CalculatorButton>
    with SingleTickerProviderStateMixin {
  double _scale = 1.0;

  void _onTapDown(_) {
    setState(() => _scale = 0.95);
  }

  void _onTapUp(_) {
    setState(() => _scale = 1.0);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    Color bg;
    Color fg = Colors.white;

    if (widget.isAccent) {
      bg = theme.colorScheme.secondary;
    } else if (widget.isSecondary) {
      bg = theme.colorScheme.surfaceVariant;
      fg = theme.colorScheme.onSurface;
    } else {
      bg = theme.colorScheme.primary;
    }

    return Expanded(
      flex: widget.flex.toInt(),
      child: Padding(
        padding: const EdgeInsets.all(kButtonSpacing / 2),
        child: GestureDetector(
          onTapDown: _onTapDown,
          onTapUp: _onTapUp,
          onTapCancel: () => setState(() => _scale = 1.0),
          onTap: widget.onTap,
          onLongPress: widget.onLongPress,
          child: AnimatedScale(
            scale: _scale,
            duration: const Duration(milliseconds: 200),
            child: Container(
              decoration: BoxDecoration(
                color: bg,
                borderRadius: BorderRadius.circular(kButtonRadius),
              ),
              alignment: Alignment.center,
              child: Text(
                widget.label,
                style: TextStyle(
                  fontSize: 20,
                  color: fg,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
