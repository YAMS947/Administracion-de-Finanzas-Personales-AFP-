enum EstadoPantalla{cargando, conDatos, error}

class PantallaPerfil{
  EstadoPantalla estadoActual = EstadoPantalla.cargando;

  void actualizarPantalla(){
    switch (estadoActual){
      case EstadoPantalla.cargando{
        print();
      }
    }
  }

  void simularDescarga(){
    print("---Inciando descarga del perfil ---");
    estadoActual = EstadoPantalla.cargando;

  }
}

void main(){
  PantallaPerfil miApp = PantallaPerfil();
  miApp.simularDescarga();
}