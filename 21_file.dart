import 'dart:convert';
import 'dart:io';

Future<void> main() async {
  var file = File('product.json');
  Map data = {'title': 'dart', 'price': 500, 'Available': true};
  String product = jsonEncode(data);
  await file.writeAsString(product);

  var back = jsonDecode(product);
  print(back['title']);
}
