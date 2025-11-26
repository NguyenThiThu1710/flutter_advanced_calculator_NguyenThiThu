import 'dart:math';

class ProgrammerLogic {
  int toInt(String value, String base) {
    value = value.trim();
    switch (base) {
      case 'BIN':
        return int.parse(value, radix: 2);
      case 'OCT':
        return int.parse(value, radix: 8);
      case 'DEC':
        return int.parse(value, radix: 10);
      case 'HEX':
        return int.parse(value, radix: 16);
      default:
        return int.parse(value);
    }
  }

  String fromInt(int value, String base) {
    switch (base) {
      case 'BIN':
        return value.toRadixString(2);
      case 'OCT':
        return value.toRadixString(8);
      case 'DEC':
        return value.toRadixString(10);
      case 'HEX':
        return value.toRadixString(16).toUpperCase();
      default:
        return value.toString();
    }
  }

  int bitwise(String op, int a, [int? b]) {
    switch (op) {
      case 'AND':
        return a & b!;
      case 'OR':
        return a | b!;
      case 'XOR':
        return a ^ b!;
      case 'NOT':
        return ~a;
      case '<<':
        return a << b!;
      case '>>':
        return a >> b!;
      default:
        throw Exception('Unknown op $op');
    }
  }
}
