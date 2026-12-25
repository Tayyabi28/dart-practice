class Device {
  String brand = '';
  void turnon() {
    print('device $brand is on now!');
  }
}

class Laptop extends Device {
  void code() {
    print('coding is start on .');
  }
}

void main() {
  var b1 = Laptop();
  b1.brand = 'dell';
  b1.turnon();
  b1.code();
}
