String validarAcceso(String usuario, String contrasena, bool activo) {
  if (usuario.isEmpty || contrasena.isEmpty) {
    return 'Error: campos vacíos';
  } else if (usuario != 'admin' || contrasena != '1234') {
    return 'Credenciales incorrectas';
  } else if (!activo) {
    return 'Usuario inactivo';
  } else {
    return 'Acceso concedido';
  }
}

void main() {
  print(validarAcceso('admin', '1234', true));   // Acceso concedido
  print(validarAcceso('', '1234', true));        // Error: campos vacíos
  print(validarAcceso('admin', '0000', true));   // Credenciales incorrectas
  print(validarAcceso('admin', '1234', false));  // Usuario inactivo
}