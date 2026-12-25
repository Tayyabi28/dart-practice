class MobileBalance {
  int _balance = 0;
  int get balance => _balance;
  void rechange(int amount) {
    if (amount > 0) {
      _balance += amount;
    } else {
      print('invalid amount');
    }
  }

  void call(int min) {
    int cost = min * 3;
    if (min <= 0) {
      print('wrong min');
    } else {
      if (balance >= cost) {
        _balance -= cost;
      } else {
        print('insuffient balance');
      }
    }
  }
}

void main() {
  var n1 = MobileBalance();
  n1.rechange(100);
  n1.call(10);
  n1.call(50);
  n1.rechange(-30);
  print(n1.balance);
}
