void showName(String? nickname) {
  if (nickname == null || nickname == '') {
    print('Mahman ${nickname?.length ?? 0}');
  } else {
    print('$nickname ${nickname?.length}');
  }
}

void main() {
  showName('Tayyab');
  showName(null);
  showName('');
}
