import 'dart:convert';

void main() {
  Map data = {'title': 'dart', 'price': 500, 'Available': true};
  String text = jsonEncode(data);
  print(text);
  var back = jsonDecode(text);
  print(back['title']);
  print(back['price']);
  print(back['Available']);
}
