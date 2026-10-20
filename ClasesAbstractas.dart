abstract class RepositorioDatos {
  void guardarDato(String dato);
}

class AlmacenamientoLocal implements RepositorioDatos{
  @override
  void guardarDato(String dato){
    print("Guardando '$dato' en la memoria del telefon.");
  }
}

class AlmacenamientoNube implements RepositorioDatos{
  @override
  void guardarDato(String dato){
    print("Conectando a internet... Guardando 'dato' en el servidor.");
  }
}

void main(){
  RepositorioDatos miBaseDeDatos = AlmacenamientoNube();

  miBaseDeDatos.guardarDato("Foto_de_perfil.png");
}