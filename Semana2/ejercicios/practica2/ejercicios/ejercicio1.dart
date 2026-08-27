void main(){
  final ventas = <double>[45.3, 120.5, 80.0, 30.0, 95.0];

  final total = ventas.fold(0.0, (sum, v)=>sum + v);
  final promedio = total/ventas.length;
  final mayorVenta = ventas.reduce((curr, next)=>curr > next ? curr: next);
  final ventasMayores50 = ventas.where((v)=>v>50).toList();

  print('Total ventas: \$${total.toStringAsFixed(2)}');
  print('Promedio ventas: \$${promedio.toStringAsFixed(2)}');
  print('Venta mayor: \$${mayorVenta.toStringAsFixed(2)}');
  print('Ventas mayores a \$50: $ventasMayores50}');
}