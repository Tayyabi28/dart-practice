void main() {
  var kitchen = ['roti', 'doodh', 'anday'];
  kitchen.add('chai');
  kitchen.insert(0, 'cheeni');
  kitchen.remove('doodh');
  kitchen.removeAt(0);
  kitchen[1] = 'bread';
  kitchen.sort();

  print(kitchen);
}
