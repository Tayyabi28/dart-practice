import 'dart:ffi';

class Vehicle {
  String maker;
  int price;
  Vehicle(this.maker, this.price);

  void info() {
    print('Maker $maker price $price');
  }
}

class Bike extends Vehicle {
  int cc;
  Bike(super.maker, super.price, this.cc);
  @override
  void info() {
    super.info();
    print('cc: $cc');
  }
}

class Car extends Vehicle {
  int seat;
  Car(super.maker, super.price, this.seat);
  @override
  void info() {
    super.info();
    print('Seat:$seat');
  }
}

void main() {
  var c1 = Car('Suzuki', 2500000, 5);
  var b1 = Bike('Honda', 160000, 70);
  b1.info();
  c1.info();
}
