enum EstadoPantalla{cargando, conDatos, error}

class PantallaPerfil{
  EstadoPantalla estadoActual = EstadoPantalla.cargando;

  void actualizarPantalla() {
    switch (estadoActual) {
      case EstadoPantalla.cargando:
        print("Mostrando pantalla de carga");
        break;
      case EstadoPantalla.conDatos:
        print("Mostrando datos del perfil");
        break;
      case EstadoPantalla.error:
        print("Mostrando mensaje de error");
        break;
    }
  }

  void simularDescarga() {
    print("---Inciando descarga del perfil ---");
    estadoActual = EstadoPantalla.cargando;

  }
}

void main() {
  PantallaPerfil miApp = PantallaPerfil();
  miApp.simularDescarga();
  miApp.actualizarPantalla();
}