import 'dart:io';

void main() {
  print("Enter first number: ");
  double num1 = double.parse(stdin.readLineSync()!);

  print("Choose (+, -, *, /): ");
  String? op = stdin.readLineSync();

  print("Enter second number: ");
  double num2 = double.parse(stdin.readLineSync()!);

  double ans;

  if (op == '+' ) {
    ans = num1 + num2;
  } else if (op == '-' ) {
    ans = num1 - num2;
  } else if (op == '*' ) {
    ans = num1 * num2;
  } else if (op == '/') {
    if (num2 == 0) {
      print("ZeroDivisionError: Cannot divide by zero");
      return;
    } else {
      ans = num1 / num2;
    }
  } else {
    print("Error: Invalid operator.");
    return;
  }

  print("$num1 $op $num2 = $ans");
}