mixin Volador{
  void despegar(){
    print("Elevándose hacia el cielo");
  }
}

class Animal {
  String nombre;
  Animal(this.nombre);
}

class Vehiculo{
  String marca;
  Vehiculo(this.marca);
}

class Pajaro extends Animal with Volador{
  Pajaro(String nombre) : super(nombre);
}

class Avion extends Vehiculo with Volador{
  Avion(String marca) : super (marca);
}

void main(){
  Pajaro miLoro = Pajaro("Pancho");
  Avion miBoeing = Avion("Boeing 747");

  miLoro.despegar();
  miBoeing.despegar();
}