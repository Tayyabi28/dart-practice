void main() {
  for (var i = 0; i <= 30; i++) {
    if (i % 3 == 0 && i % 5 == 0) {
      print('Fizzbuzz');
    } else if (i % 3 == 0) {
      print('Fizz');
    } else if (i % 5 == 0) {
      print('buzz');
    } else {
      print(i);
    }
  }
}
