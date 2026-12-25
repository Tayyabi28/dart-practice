abstract class Applience {
  String name;
  Applience(this.name);

  int watts();
  void details() {
    print('name $name watts ${watts()}');
  }
}

class fan extends Applience {
  fan(super.name);
  @override
  int watts() {
    return 80;
  }
}

class blub extends Applience {
  blub(super.name);
  @override
  int watts() {
    return 12;
  }
}

class AC extends Applience {
  int tons;
  AC(super.name, this.tons);

  @override
  int watts() {
    return tons * 1200;
  }
}

void main() {
  var total = 0;
  List<Applience> items = [fan('Fan'), blub('Blub'), AC('AC', 2)];
  for (var i in items) {
    i.details();
    total += i.watts();
  }
  print(total);
}
