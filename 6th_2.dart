class House {
  int id;
  String name;
  double price;

  House(this.id, this.name, this.price);

  void display() {
    print('ID: $id, Name: $name, Price: \$${price.toStringAsFixed(2)}');
  }
}

void main() {
  House house1 = House(1, 'Green Villa', 2500000);
  House house2 = House(2, 'Blue Cottage', 1800000);
  House house3 = House(3, 'Sunset Residency', 3200000);

  List<House> houses = [house1, house2, house3];

  print('--- House Details ---');
  for (var house in houses) {
    house.display();
  }
}
