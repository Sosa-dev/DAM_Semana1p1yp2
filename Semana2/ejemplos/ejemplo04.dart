import 'dart:io';


void main(){
  stdout.write('Ingrese una calificaciòn entre 0 y 10: ');
  double? calificacion = double.tryParse(stdin.readLineSync()??'');

  if (calificacion == null || calificacion < 0 || calificacion > 10){
    print('La calificación ingresada no es valida.');
    return;
  }

  if(calificacion >=9){
    print('Categoria: Excelente');
  }else if(calificacion >=8){
    print('Categoria: Muy Bueno');
  }else if(calificacion >=7){
    print('Categoria: Bueno');
  }else if(calificacion >=6){
    print('Categoria: Regular');
  }else{
    print('Categoria: Reprobado');
  }
}