class Estudiante {
  final String nombre;
  final String carrera;
  final List<double> _notas;

  Estudiante({
    required this.nombre,
    required this.carrera,
    required List<double> notas,
  }) : _notas = notas;

  List<double> get notas => List.unmodifiable(_notas);

  double get promedio =>
    _notas.isEmpty ? 0.0 : _notas.fold(0.0, (s,n)=> s + n)/_notas.length;

  bool get aprobado => promedio >= 7.0;

  void agregarNota(double nuevaNota){
    if (nuevaNota >= 0 && nuevaNota<=10){
      _notas.add(nuevaNota);
    } else {
      print('Nota inválida: debe estar entre 0 y 10');
    }
  }
}

void main(){
  final est = Estudiante(nombre: 'Brayant', carrera: 'Desarrollo de Software', notas: [8.0, 9.0]);

  est.agregarNota(7.5);
  print('Promedio de ${est.nombre}: ${est.promedio.toStringAsFixed(2)}');
  print('Estado ${est.aprobado ? "Aprobado" : "Reprobado"}');
}