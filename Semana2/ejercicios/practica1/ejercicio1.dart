import 'dart:io';

double convertirCelsiusAFahrenheit(double celsius) {
  double fahrenheit = (celsius * 9 / 5) + 32;
  return fahrenheit;
}

double convertirCelsiusAKelvin(double celsius) {
  double kelvin = celsius + 273.15;
  return kelvin;
}

void main(){
  stdout.write('Ingrese la temperatura en grados Celsius: ');
  double celsius = double.tryParse(stdin.readLineSync()?? '') ?? 0.0;

  print('La conversion de grados Celsius a Fahrenheit ${convertirCelsiusAFahrenheit(celsius)}');
  print('La conversion de grados Celsius a Kelvin ${convertirCelsiusAKelvin(celsius)}');
}