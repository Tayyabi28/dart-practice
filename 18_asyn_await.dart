Future<String> fetchUser() {
  return Future.delayed(Duration(seconds: 2), () => 'Tayyab');
}

Future<int> fetchMarks() {
  return Future.delayed(Duration(seconds: 3), () => 85);
}

Future<void> main() async {
  print('loading...');
  var result = await Future.wait([fetchUser(), fetchMarks()]);

  print(result[0]);
  print(result[1]);
  print('done');
}
