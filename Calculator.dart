import 'dart:io';

void main() {
  while (true) {
    print("\nSimple Dart Calculator");

    // First number
    stdout.write("Enter first number: ");
    double? num1 = double.tryParse(stdin.readLineSync()?? '');
    if (num1 == null) {
      print("Please Input First Number!");
      continue;
    }

    // Operator
    stdout.write("Enter operator (+, -, *, /): ");
    String? op = stdin.readLineSync();
    if (op == null || op.isEmpty) {
      print("Please Input Operator!");
      continue;
    }

    // Second number
    stdout.write("Enter second number: ");
    double? num2 = double.tryParse(stdin.readLineSync()?? '');
    if (num2 == null) {
      print("Please Input Second Number!");
      continue;
    }

    // Calculate
    double? result = computeResult(num1, num2, op);

    // Show result if valid
    if (result != null) {
      print("Result: $result");
      break;
    }
  }
}

double? computeResult(double num1, double num2, String op) {
  switch (op) {
    case '+':
      return num1 + num2;
    case '-':
      return num1 - num2;
    case '*':
      return num1 * num2;
    case '/':
      if (num2 == 0) {
        print("Cannot divide by zero.");
        return null;
      }
      return num1 / num2;
    default:
      print("Invalid operator.");
      return null;
  }
}