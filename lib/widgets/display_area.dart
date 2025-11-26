import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../constants.dart';
import '../providers/calculator_provider.dart';

class DisplayArea extends StatefulWidget {
  final String expression;
  final String previousResult;
  final String? errorMessage;

  const DisplayArea({
    super.key,
    required this.expression,
    required this.previousResult,
    required this.errorMessage,
  });

  @override
  State<DisplayArea> createState() => _DisplayAreaState();
}

class _DisplayAreaState extends State<DisplayArea>
    with SingleTickerProviderStateMixin {
  late AnimationController _shakeController;
  late Animation<double> _shakeAnimation;
  String? _lastError;

  @override
  void initState() {
    super.initState();
    _shakeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
    _shakeAnimation = Tween<double>(begin: 0, end: 8)
        .chain(CurveTween(curve: Curves.easeInOut))
        .animate(_shakeController);
  }

  @override
  void didUpdateWidget(DisplayArea oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.errorMessage != null &&
        widget.errorMessage!.isNotEmpty &&
        widget.errorMessage != _lastError) {
      _shakeController.forward(from: 0);
      _lastError = widget.errorMessage;
    }
  }

  @override
  void dispose() {
    _shakeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final provider = context.watch<CalculatorProvider>();

    return GestureDetector(
      onScaleUpdate: (details) {
        final newSize = provider.displayFontSize * details.scale;
        provider.updateFontSize(newSize);
      },
      child: Padding(
        padding: const EdgeInsets.all(kScreenPadding),
        child: AnimatedBuilder(
          animation: _shakeAnimation,
          builder: (context, child) {
            return Transform.translate(
              offset: Offset(
                widget.errorMessage != null ? _shakeAnimation.value : 0,
                0,
              ),
              child: child,
            );
          },
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: theme.colorScheme.surface,
              borderRadius: BorderRadius.circular(kDisplayRadius),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                AnimatedOpacity(
                  opacity: widget.previousResult.isEmpty ? 0.0 : 1.0,
                  duration: const Duration(milliseconds: 300),
                  child: Align(
                    alignment: Alignment.centerRight,
                    child: Text(
                      widget.previousResult,
                      style: TextStyle(
                        fontSize: provider.displayFontSize * 0.6,
                        color: theme.textTheme.bodySmall
                            ?.color
                            ?.withOpacity(0.6),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                ConstrainedBox(
                  constraints: const BoxConstraints(
                    minHeight: 40,
                    maxHeight: 120,
                  ),
                  child: SingleChildScrollView(
                    reverse: true,
                    child: Align(
                      alignment: Alignment.bottomRight,
                      child: AnimatedSwitcher(
                        duration: const Duration(milliseconds: 250),
                        transitionBuilder: (child, animation) {
                          return FadeTransition(
                            opacity: animation,
                            child: child,
                          );
                        },
                        child: Text(
                          widget.expression.isEmpty ? '0' : widget.expression,
                          key: ValueKey(widget.expression),
                          textAlign: TextAlign.right,
                          style: TextStyle(
                            fontSize: provider.displayFontSize,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                if (widget.errorMessage != null &&
                    widget.errorMessage!.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: AnimatedOpacity(
                      opacity: 1.0,
                      duration: const Duration(milliseconds: 300),
                      child: Text(
                        widget.errorMessage!,
                        style: const TextStyle(
                          color: Colors.redAccent,
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
