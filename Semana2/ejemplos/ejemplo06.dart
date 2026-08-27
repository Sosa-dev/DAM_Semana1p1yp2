import 'dart:io';

void main(){
  stdout.write('Ingrese un número entero positivo: ');
  int limite = int.tryParse(stdin.readLineSync()?? '') ?? 0;

  if (limite <= 0){
    print('Debe ingresar un número mayor que cero.');
    return;
  }

  int numeroActual = 2;
  int suma = 0;

  while (numeroActual<=limite){
    suma += numeroActual;
    numeroActual += 2;
  }
  print('La suma de los números pares entre 1 y $limite es: $suma');
}