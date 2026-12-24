void main() {
  var total = 0;
  var marks = <String, int>{'ali': 60, 'sara': 85, 'bilal': 40};
  marks['hina'] = 75;
  marks['ali'] = 65;
  marks.remove('bilal');
  for (var m in marks.entries) {
    total += m.value;
    print('${m.key}: ${m.value}');
  }
  print('total $total');
  var avg = total / marks.length;
  print(avg);
}
