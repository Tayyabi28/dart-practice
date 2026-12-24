double bill(double units, {double rate = 30}) {
  if (units < 0) {
    return 0;
  } else {
    double b = rate * units;
    return b;
  }
}

void main() {
  print(bill(23));
  print(bill(23, rate: 50));
  print(bill(-4));
}
