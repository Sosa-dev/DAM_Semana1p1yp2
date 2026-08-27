import 'dart:io';

void main(){
    stdout.write("Ingrese un numero entero: ");
    int numero = int.tryParse(stdin.readLineSync()?? '')?? 0;

    if (numero >0){
        print('El número es positivo.');
    } else if (numero<0){
        print('El numero es negativo.');
    }else{
        print('El numero es igual a cero.');
    }

    if (numero%2 == 0){
        print('El numero es par.');
    }else {
        print('El numero es impar');
    }
}