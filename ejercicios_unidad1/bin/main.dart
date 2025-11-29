import 'dart:io';
import 'package:ejercicios_unidad1/ejercicios.dart';

void main() {
  bool keepRunning = true;

  final Map<int, void Function()> actions = {
    1: handlePositivePowerV2,
    2: handleDoubleOrTripleV2,
    3: handleRootOrSquareV2,
    4: handleCirclePerimeterV2,
    5: handleMidweekDayV2,
    6: handleTaxCalculatorV2,
    7: handleRemainderFinderV2,
    8: handleSumOfEvensV2,
    9: handleFractionDifferenceV2,
    10: handleStringLengthV2,
    11: handleAverageOfFourV2,
    12: handleSmallestOfFiveV2,
    13: handleVowelCounterV2,
    14: handleFactorialFinderV2,
    15: handleInRangeValidatorV2,
  };

  while (keepRunning) {
    _showMenu();

    final String? input = stdin.readLineSync();
    final int? option = int.tryParse(input ?? '');

    if (option == null) {
      print('Opción inválida.\n');
      continue;
    }

    if (option == 0) {
      print('Saliendo del programa...');
      keepRunning = false;
      continue;
    }

    final action = actions[option];

    if (action == null) {
      print('Opción no válida.\n');
    } else {
      action();
    }

    print('');
  }
}

void _showMenu() {
  print('=========================');
  print('   MENÚ DE EJERCICIOS V2 ');
  print('=========================');
  print('1. Positive Power');
  print('2. Double or Triple');
  print('3. Root or Square');
  print('4. Circle Perimeter');
  print('5. Midweek Day');
  print('6. Tax Calculator');
  print('7. Remainder Finder');
  print('8. Sum of Evens');
  print('9. Fraction Difference');
  print('10. String Length');
  print('11. Average of Four');
  print('12. Smallest of Five');
  print('13. Vowel Counter');
  print('14. Factorial Finder');
  print('15. InRange Validator');
  print('0. Salir');
  stdout.write('Elija una opción: ');
}

// ---- Handlers V2 ----

void handlePositivePowerV2() {
  stdout.write('Ingrese un número entero: ');
  final int n = int.parse(stdin.readLineSync() ?? '0');
  final String result = ExercisesV2.solvePositivePower(n);
  print('Resultado: $result');
}

void handleDoubleOrTripleV2() {
  stdout.write('Ingrese el primer número entero: ');
  final int a = int.parse(stdin.readLineSync() ?? '0');
  stdout.write('Ingrese el segundo número entero: ');
  final int b = int.parse(stdin.readLineSync() ?? '0');
  final String result = ExercisesV2.solveDoubleOrTriple(a, b);
  print('Resultado: $result');
}

void handleRootOrSquareV2() {
  stdout.write('Ingrese un número entero: ');
  final int n = int.parse(stdin.readLineSync() ?? '0');
  final String result = ExercisesV2.solveRootOrSquare(n);
  print('Resultado: $result');
}

void handleCirclePerimeterV2() {
  stdout.write('Ingrese el radio del círculo: ');
  final double r = double.parse(stdin.readLineSync() ?? '0');
  final String result = ExercisesV2.computeCirclePerimeter(r);
  print('Perímetro: $result');
}

void handleMidweekDayV2() {
  stdout.write('Ingrese un número entre 1 y 7: ');
  final int d = int.parse(stdin.readLineSync() ?? '0');
  final String result = ExercisesV2.getWorkingDayName(d);
  print('Resultado: $result');
}

void handleTaxCalculatorV2() {
  stdout.write('Ingrese su salario anual: ');
  final double s = double.parse(stdin.readLineSync() ?? '0');
  final String result = ExercisesV2.calculateTax(s);
  print('Resultado: $result');
}

void handleRemainderFinderV2() {
  stdout.write('Ingrese el primer número entero: ');
  final int a = int.parse(stdin.readLineSync() ?? '0');
  stdout.write('Ingrese el segundo número entero: ');
  final int b = int.parse(stdin.readLineSync() ?? '1');
  final String result = ExercisesV2.getRemainder(a, b);
  print('Residuo: $result');
}

void handleSumOfEvensV2() {
  final String result = ExercisesV2.sumEvenNumbersTo50();
  print('La suma de pares entre 1 y 50 es: $result');
}

void handleFractionDifferenceV2() {
  stdout.write('Ingrese la primera fracción (ej: 1/2): ');
  final String f1 = stdin.readLineSync() ?? '';
  stdout.write('Ingrese la segunda fracción (ej: 1/3): ');
  final String f2 = stdin.readLineSync() ?? '';
  final String result = ExercisesV2.fractionDifferenceV2(f1, f2);
  print('Diferencia: $result');
}

void handleStringLengthV2() {
  stdout.write('Ingrese una palabra: ');
  final String word = stdin.readLineSync() ?? '';
  final String result = ExercisesV2.getWordLength(word);
  print('Longitud: $result');
}

void handleAverageOfFourV2() {
  stdout.write('Ingrese el primer número: ');
  final double a = double.parse(stdin.readLineSync() ?? '0');
  stdout.write('Ingrese el segundo número: ');
  final double b = double.parse(stdin.readLineSync() ?? '0');
  stdout.write('Ingrese el tercer número: ');
  final double c = double.parse(stdin.readLineSync() ?? '0');
  stdout.write('Ingrese el cuarto número: ');
  final double d = double.parse(stdin.readLineSync() ?? '0');

  final String result =
      ExercisesV2.calculateAverageOfFour(a, b, c, d);
  print('Promedio: $result');
}

void handleSmallestOfFiveV2() {
  final List<double> nums = [];
  for (int i = 1; i <= 5; i++) {
    stdout.write('Ingrese el número $i: ');
    final double n = double.parse(stdin.readLineSync() ?? '0');
    nums.add(n);
  }
  final String result = ExercisesV2.findSmallestOfFive(nums);
  print('El más pequeño es: $result');
}

void handleVowelCounterV2() {
  stdout.write('Ingrese una palabra: ');
  final String word = stdin.readLineSync() ?? '';
  final String result = ExercisesV2.countVowels(word);
  print('Cantidad de vocales: $result');
}

void handleFactorialFinderV2() {
  stdout.write('Ingrese un número entero: ');
  final int n = int.parse(stdin.readLineSync() ?? '0');
  final String result = ExercisesV2.factorialOf(n);
  print('Factorial: $result');
}

void handleInRangeValidatorV2() {
  stdout.write('Ingrese un número entero: ');
  final int n = int.parse(stdin.readLineSync() ?? '0');
  final String result = ExercisesV2.validateRange10to20(n);
  print('Resultado: $result');
}