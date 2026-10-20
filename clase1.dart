void main(){
    UserProfile user1 = UserProfile("Santos", 20);
    UserProfile user2 = UserProfile("Javier", 22);
    user1.saludar();
    user2.saludar();
}

class UserProfile{
    // Propiedades
    String name;
    int edad;

    UserProfile(this.name, this.edad); // Constructor

    void saludar() { 
        print("Hi, my names is: $name");
    }
}