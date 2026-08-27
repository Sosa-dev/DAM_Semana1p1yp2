void main(){
  final inventario = <Map<String, dynamic>>[
    {'nombre': 'Laptop', 'precio': 750.0, 'stock': 5},
    {'nombre': 'Impresora', 'precio': 150.0, 'stock': 0},
    {'nombre': 'Audifonos', 'precio': 25.0, 'stock': 12},
  ];

  double valorTotalInventario = 0;

  print('--- Productos Disponibles ---');
  for (final prod in inventario){
    final nombre = prod['nombre'] as String? ?? 'Desconocido';
    final precio = (prod['precio'] as num?)?.toDouble() ?? 0.0;
    final stock = prod['stock'] as int? ?? 0;

    if (stock > 0){
      print('$nombre - Stock: $stock - Precio: \$$precio');
      valorTotalInventario +=(precio * stock);
    }
  }

  print('Vlor total del inventario: \$${valorTotalInventario.toStringAsFixed(2)}');
}