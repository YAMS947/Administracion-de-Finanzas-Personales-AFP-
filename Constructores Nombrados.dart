class Usuario{
  String nombre;
  int edad;

  Usuario(this.nombre, this.edad);

  Usuario.desdeInternet(Map<String, dynamic> datosJson)
  : nombre = datosJson['nombre_usuario'],
  edad = datosJson['edad_usuario']{
    print("!Usuario $nombre creado a partir de datos de internet!");
  }

  void mostrarPerfil(){
    print("Perfil: $nombre, $edad años.");
  }
}

void main(){
  Usuario user1 = Usuario("Carlos", 25);
  user1.mostrarPerfil();

  Map<String, dynamic> respuestaBaseDatos = {
    'nombre_usuario': 'Ana_Gamer',
    'edad_usuario': 22,
  };

  Usuario user2 = Usuario.desdeInternet(respuestaBaseDatos);
  user2.mostrarPerfil();
}