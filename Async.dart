void main() async{
  print("1. El usuario presionó el botón 'Inicia Sesión'");
  print("2. Mostrando animación de carga...");

  String resultado = await validarCredencialesEnServidor();

  print("4. Animación detenida.");
  print("5. Resultado: $resultado");
}

Future<String> validarCredencialesEnServidor() async{
  await Future.delayed(Duration(seconds:10));

  return "Credenciales válidas";
}