class Cuenta {
  final String titular;
  double _saldo;

  Cuenta({required this.titular, double saldoInicial = 0.0}) : _saldo = saldoInicial>= 0 ? saldoInicial : 0.0;

  double get saldo => _saldo;

  void depositar(double cantidad){
    if (cantidad > 0){
      _saldo += cantidad;
      print('Depòsito exitoso de \$$cantidad');
    }else {
      print('La cantidad a depositar debe ser positiva');
    }
  }

  bool retirar(double cantidad){
    if (cantidad <= 0){
      print('La cantidad a retirar debe ser mayor a 0');
      return false;
    }
    if(cantidad <= _saldo){
      _saldo -= _saldo;
      print('Retiro exitoso de \$$cantidad');
      return true;
    }else{
      print('Fondos insuficientes.');
      return false;
    }
  }
}

void main(){
  final cuenta = Cuenta(titular: 'Brayant Sosa', saldoInicial: 100.0);
  cuenta.depositar(50.0);
  cuenta.retirar(30.0);
  print('Saldo final de ${cuenta.titular}: \$${cuenta.saldo.toStringAsFixed(2)}');
}