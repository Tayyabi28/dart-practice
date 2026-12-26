double divide(int a, int b) {
  if (b <= 0) {
    throw Exception('b now allow negative');
  } else {
    return a / b;
  }
}

void main() {
  try {
    print(divide(10, 2));
    print(divide(12, 0));
  } catch (e) {
    print(e);
  }
}
