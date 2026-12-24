void main() {
  var cricket = <String>{'hamza', 'usman', 'zain'};
  var football = <String>{'zain', 'ahmad', 'usman'};
  cricket.add('daniyal');
  football.remove('ahmad');
  print(cricket.intersection(football));
  print(cricket.difference(football));
  print(cricket.union(football).length);
}
