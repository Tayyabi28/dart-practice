class Notification {
  String name;
  Notification(this.name);
  void send() {
    print('msg send to $name');
  }
}

class sms extends Notification {
  sms(super.name);
  @override
  void send() {
    print('sms send to $name');
  }
}

class email extends Notification {
  email(super.name);
  @override
  void send() {
    print('email send to $name');
  }
}

class Whatsapp extends Notification {
  Whatsapp(super.name);
  @override
  void send() {
    print('Whatsapp send to $name');
  }
}

void main() {
  List<Notification> noti = [sms('ali'), email('Tayyab'), Whatsapp('ahmad')];
  for (var n in noti) {
    n.send();
  }
}
