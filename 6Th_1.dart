class Laptop {
  int id;
  String name;
  int ram;


  Laptop(this.id, this.name, this.ram);

  void display() {
    print('ID: $id, Name: $name, RAM: ${ram}GB');
  }
}

void main() {
  // Create 3 objects of Laptop
  Laptop laptop1 = Laptop(1, 'Dell Inspiron', 8);
  Laptop laptop2 = Laptop(2, 'HP Pavilion', 16);
  Laptop laptop3 = Laptop(3, 'Lenovo ThinkPad', 32);

  print('Laptop Details ');
  laptop1.display();
  laptop2.display();
  laptop3.display();
}
