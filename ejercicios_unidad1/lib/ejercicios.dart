import 'dart:math';

class ExercisesV2 {
  // Punto 1 - Positive Power
  static String solvePositivePower(int n) {
    if (n < 0) {
      return 'Número negativo.';
    }
    // 0 y positivos → n^2
    final int square = n * n;
    return square.toString();
  }

  // Punto 2 - Double or Triple
  static String solveDoubleOrTriple(int first, int second) {
    int result;

    if (first == second) {
      // si son iguales → doble
      result = first * 2;
    } else {
      // si first > second → doble del primero, si no → triple del segundo
      result = first > second ? first * 2 : second * 3;
    }

    return result.toString();
  }

  // Punto 3 - Root or Square
  static String solveRootOrSquare(int n) {
    if (n <= 0) {
      final int sq = n * n;
      return sq.toString();
    }
    final double raiz = sqrt(n.toDouble());
    return raiz.toStringAsFixed(2);
  }

  // Punto 4 - Circle Perimeter
  static String computeCirclePerimeter(double radius) {
    const double piLocal = pi;
    final double perimeter = 2 * piLocal * radius;
    return perimeter.toStringAsFixed(2);
  }

  // Punto 5 - Midweek Day
  static String getWorkingDayName(int day) {
    final List<String> workingDays = [
      'Lunes',
      'Martes',
      'Miércoles',
      'Jueves',
      'Viernes',
    ];

    if (day >= 1 && day <= 5) {
      return workingDays[day - 1];
    }

    return 'Número fuera del rango laboral.';
  }

  // Punto 6 - Tax Calculator
  static String calculateTax(double yearlySalary) {
    final double excedente = yearlySalary - 12000;
    if (excedente <= 0) {
      return 'No debe impuestos.';
    }
    final double impuesto = excedente * 0.15;
    return impuesto.toStringAsFixed(2);
  }

  // Punto 7 - Remainder Finder
  static String getRemainder(int dividend, int divisor) {
    if (divisor == 0) {
      return 'No se puede dividir por cero.';
    }
    final int remainder = dividend % divisor;
    return remainder.toString();
  }

  // Punto 8 - Sum of Evens
  static String sumEvenNumbersTo50() {
    // fórmula de suma de pares 2,4,...,50
    // 2(1+2+...+25) = 2 * (25*26/2) = 25*26 = 650
    const int lastEvenIndex = 25;
    final int sumNaturals = lastEvenIndex * (lastEvenIndex + 1) ~/ 2;
    final int sumEvens = 2 * sumNaturals;
    return sumEvens.toString();
  }

  // Punto 9 - Fraction Difference (a/b - c/d)
  static String fractionDifferenceV2(String frac1, String frac2) {
    final List<String> f1 = frac1.split('/');
    final List<String> f2 = frac2.split('/');

    if (f1.length != 2 || f2.length != 2) {
      return 'Formato inválido. Use a/b.';
    }

    final int? a = int.tryParse(f1[0]);
    final int? b = int.tryParse(f1[1]);
    final int? c = int.tryParse(f2[0]);
    final int? d = int.tryParse(f2[1]);

    if (a == null || b == null || c == null || d == null || b == 0 || d == 0) {
      return 'Valores inválidos en las fracciones.';
    }

    int numerador = (a * d) - (c * b);
    int denominador = b * d;

    if (numerador == 0) {
      return '0';
    }

    final int divisor = _gcdRecursive(numerador.abs(), denominador.abs());
    numerador ~/= divisor;
    denominador ~/= divisor;

    if (denominador < 0) {
      numerador = -numerador;
      denominador = -denominador;
    }

    return '$numerador/$denominador';
  }

  // MCD recursivo (distinto al anterior)
  static int _gcdRecursive(int a, int b) {
    if (b == 0) return a;
    return _gcdRecursive(b, a % b);
  }

  // Punto 10 - String Length
  static String getWordLength(String word) {
    int count = 0;
    for (final _ in word.runes) {
      count++;
    }
    return count.toString();
  }

  // Punto 11 - Average of Four
  static String calculateAverageOfFour(
      double a, double b, double c, double d) {
    final List<double> values = [a, b, c, d];
    double total = 0;
    for (final v in values) {
      total += v;
    }
    final double avg = total / values.length;
    return avg.toStringAsFixed(2);
  }

  // Punto 12 - Smallest of Five
  static String findSmallestOfFive(List<double> numbers) {
    if (numbers.isEmpty) {
      return 'Lista vacía.';
    }

    double minValue = numbers.first;
    for (final value in numbers) {
      if (value < minValue) {
        minValue = value;
      }
    }
    return minValue.toString();
  }

  // Punto 13 - Vowel Counter
  static String countVowels(String word) {
    const Set<String> vowels = {
      'a',
      'e',
      'i',
      'o',
      'u',
      'á',
      'é',
      'í',
      'ó',
      'ú',
    };

    int count = 0;
    final String lower = word.toLowerCase();

    for (int i = 0; i < lower.length; i++) {
      final String ch = lower[i];
      if (vowels.contains(ch)) {
        count++;
      }
    }

    return count.toString();
  }

  // Punto 14 - Factorial Finder
  static String factorialOf(int n) {
    if (n < 0) {
      return 'No existe factorial para negativos.';
    }

    int result = 1;
    int i = 1;
    while (i <= n) {
      result *= i;
      i++;
    }
    return result.toString();
  }

  // Punto 15 - InRange Validator
  static String validateRange10to20(int n) {
    final bool inside = (n >= 10 && n <= 20);
    return inside ? 'Está en el rango.' : 'Fuera del rango.';
  }
}