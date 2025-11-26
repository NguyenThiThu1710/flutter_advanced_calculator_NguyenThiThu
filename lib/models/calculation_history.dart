class CalculationItem {
  final String expression;
  final String result;
  final DateTime timestamp;
  final String mode; // 'basic' / 'scientific' / 'programmer'

  CalculationItem({
    required this.expression,
    required this.result,
    required this.timestamp,
    required this.mode,
  });

  Map<String, dynamic> toJson() => {
        'expression': expression,
        'result': result,
        'timestamp': timestamp.toIso8601String(),
        'mode': mode,
      };

  factory CalculationItem.fromJson(Map<String, dynamic> json) {
    return CalculationItem(
      expression: json['expression'],
      result: json['result'],
      timestamp: DateTime.parse(json['timestamp']),
      mode: json['mode'],
    );
  }
}
