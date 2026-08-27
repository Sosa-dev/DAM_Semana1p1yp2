import 'dart:math';

abstract class Figura{
  double calcularArea();
}

class Rectangulo extends Figura {
  final double basse;
  final double altura;

  Rectangulo(this.basse, this.altura);

  @override
  double calcularArea()=> basse * altura;
}

class Circulo extends Figura {
  final double radio;

  Circulo(this.radio);

  @override
  double calcularArea()=> pi * pow(radio, 2);
}

void main(){
  final figuras = <Figura>[
    Rectangulo(5.0, 4.0),
    Circulo(3.0),
    Rectangulo(2.5, 6.0),
  ];

  for (final f in figuras){
    print('Área de la figura: ${f.calcularArea().toStringAsFixed(2)}');
  }
}