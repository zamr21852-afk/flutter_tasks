import 'dart:io';

void main()
{
  int num1, num2;
  num result;
  print("Enter first number: ");
  num1 = int.parse(stdin.readLineSync()!);
  print("Enter second number: ");
  num2 = int.parse(stdin.readLineSync()!);
  String operation;
  print("Enter operation (+, -, *, /): ");
  operation = stdin.readLineSync()!;
  switch(operation)
  {
    case '+':
      result = num1 + num2;
      print("Result: $result");
      break;
      case '-':
      result = num1 - num2;
      print("Result: $result");
      break;
      case '*':
      result = num1 * num2;
      print("Result: $result");
      break;
      case '/':
      if(num2 != 0)
      {
        result = num1.toDouble() / num2.toDouble();
        print("Result: $result");
        break;
      }
      else
      {
        print("Error");
        break;
      }
      default:
      print("Invalid operation");
  }
}