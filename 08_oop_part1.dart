class Mobile {
  String brand;
  int battery = 50;
  Mobile(this.brand);
  void charge() {
    battery += 20;
    if (battery > 100) {
      battery = 100;
    }
  }

  void use() {
    battery -= 30;
    if (battery < 0) {
      battery = 0;
    }
  }
}

void main() {
  var m1 = Mobile('nokia');
  var m2 = Mobile('Qmobile');
  m1.charge();
  m1.charge();
  m1.charge();
  m2.use();
  print('mobile ${m1.battery}');
  print(m2.battery);
}
