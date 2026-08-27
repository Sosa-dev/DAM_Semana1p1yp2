import 'dart:io';

void main(){
  stdout.write('Ingrese su edad: ');
  int edad = int.tryParse(stdin.readLineSync()?? '') ?? 0;

  if(edad>0&&edad<120){
    if(edad<12){
      print('Usted es un niño');
    }else if(edad<=18){
      print('Usted es un adolescente');
    }else if(edad<=60){
      print('Usted es un adulto');
    }else{
      print('Usted es un adulto mayor');}
  }else{
    print('Edad no válida');
  }


}