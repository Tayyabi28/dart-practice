Future<int> withdrow(int balance, int amount) async {
  await Future.delayed(Duration(seconds: 2));
  if (amount > balance) {
    throw Exception('balance kam hai');
  } else {
    return balance - amount;
  }
}

Future<void> main() async {
  try {
    var data1 = await withdrow(1000, 300);
    print(data1);
    var data2 = await withdrow(1000, 5000);
    print(data1);
    print(data2);
  } catch (e) {
    print(e);
  }
}
