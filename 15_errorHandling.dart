void main() {
  int total = 0;
  int count = 0;
  var marks = ['75', 'abc', '90', '', '60'];
  for (var m in marks) {
    try {
      var n = int.parse(m);
      total += n;
      count++;
    } catch (e) {
      print('wrong value $m');
    }
  }
  print('total $total');
  print('average ${total / count}');
}
