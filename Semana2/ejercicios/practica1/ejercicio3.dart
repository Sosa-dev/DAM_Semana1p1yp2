import 'dart:io';

void main(){
  stdout.write('Ingrese el monto de su compra: ');
  double monto = double.tryParse(stdin.readLineSync()?? '') ?? 0.0;

  stdout.write('Tienes membresesia (si/no): ');
  String membresia = stdin.readLineSync()?.trim().toLowerCase() ?? 'no';

  double descuentoMembresia = membresia == 'si' ? monto * 0.03 : monto * 0.0;
  double descuentoMonto = monto > 100 ? monto * 0.05 : monto * 0.0;

  double subtotal = monto - descuentoMembresia - descuentoMonto;
  double iva = subtotal * 0.13;

  double total = subtotal + iva;

  print('Monto de la compra: \$${monto.toStringAsFixed(2)}');
  print('Descuento por membresía: \$${descuentoMembresia.toStringAsFixed(2)}');
  print('Descuento por monto: \$${descuentoMonto.toStringAsFixed(2)}');
  print('Subtotal: \$${subtotal.toStringAsFixed(2)}');
  print('IVA: \$${iva.toStringAsFixed(2)}');
  print('Total: \$${total.toStringAsFixed(2)}');
}