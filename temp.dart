import 'dart:io';

double celsiusAFahrenheit(double celsius) {
  return (celsius * 9 / 5) + 32;
}

double fahrenheitACelsius(double fahrenheit) {
  return (fahrenheit - 32) * 5 / 9;
}

void main() {
  print('=== Convertidor de Temperaturas ===');
  print('Seleccione tipo de conversión:');
  print('1. C a F');
  print('2. F a C');

  stdout.write('Opción: ');
  int opcion = int.parse(stdin.readLineSync()!);

  stdout.write('Ingrese el valor de la temperatura: ');
  double valor = double.parse(stdin.readLineSync()!);

  double resultado;

  if (opcion == 1) {
    resultado = celsiusAFahrenheit(valor);
    print('$valor °C = $resultado °F');
  } else if (opcion == 2) {
    resultado = fahrenheitACelsius(valor);
    print('$valor °F = $resultado °C');
  } else {
    print('Opción no válida.');
  }
}
