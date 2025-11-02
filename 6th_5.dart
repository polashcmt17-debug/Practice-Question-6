
class Camera {
  int _id = 0;
  String _brand = '';
  String _color = '';
  double _price = 0.0;

  set id(int id) => _id = id;
  set brand(String brand) => _brand = brand;
  set color(String color) => _color = color;
  set price(double price) => _price = price;

  int get id => _id;
  String get brand => _brand;
  String get color => _color;
  double get price => _price;

  void display() {
    print('ID: $_id, Brand: $_brand, Color: $_color, Price: \$${_price.toStringAsFixed(2)}');
  }
}

void main() {
  Camera cam1 = Camera();
  cam1.id = 1;
  cam1.brand = 'Canon';
  cam1.color = 'Black';
  cam1.price = 55000.0;

  Camera cam2 = Camera();
  cam2.id = 2;
  cam2.brand = 'Nikon';
  cam2.color = 'Gray';
  cam2.price = 60000.0;

  Camera cam3 = Camera();
  cam3.id = 3;
  cam3.brand = 'Sony';
  cam3.color = 'White';
  cam3.price = 72000.0;

  print('--- Camera Details ---');
  cam1.display();
  cam2.display();
  cam3.display();
}
