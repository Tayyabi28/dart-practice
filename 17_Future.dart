Future<int> fetchmarks() {
  return Future.delayed(Duration(seconds: 3), () => 85);
}

void main() {
  print('marks are fetched');
  fetchmarks().then((marks) => print(marks));
}
